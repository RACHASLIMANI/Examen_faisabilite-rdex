import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/visite.dart';

/// Local persistence of visit reports (offline work, restart-safe), in one
/// space per engineer ([useScope]), plus their local numbering.
abstract interface class VisiteLocalStore {
  /// Selects the space of one engineer (sanitized matricule).
  void useScope(String scope);

  Future<List<VisiteDraft>> loadAll();

  Future<void> write(VisiteDraft draft);

  Future<void> delete(String localId);

  /// Copies a photo next to the report and returns the stored path.
  Future<String> importPhoto(String localId, int slot, String sourcePath);

  /// Next local number `VP-AAAA-NNNN` of the engineer for [year].
  Future<String> nextNumeroLocal(int year);

  /// Next emergency affair reference `URG-AAAA-NNN` (001–999), unique for
  /// the engineer and [year]; null once 999 is reached.
  Future<String?> nextUrgenceRef(int year);
}

/// Root directory of the photos (and of the phase-1 JSON drafts).
@lazySingleton
class VisitesDirectory {
  Future<Directory> resolve() async {
    final documents = await getApplicationDocumentsDirectory();
    return Directory('${documents.path}${Platform.pathSeparator}visites');
  }
}

/// Reports in SQLite (`local_visites`), photos as files
/// (`visites/<scope>/<localId>/photo_<n>_<t>.<ext>`, atomic copies).
///
/// Migration: phase-1 drafts stored as `visites/<scope>/<localId>.json` are
/// imported on first use of the scope, then renamed `*.json.migrated`
/// (never deleted).
@LazySingleton(as: VisiteLocalStore)
class DriftVisiteLocalStore implements VisiteLocalStore {
  DriftVisiteLocalStore(this._db, this._directory);

  final AppDatabase _db;
  final VisitesDirectory _directory;
  String _scope = '_anonymous';
  final Set<String> _migrated = {};

  static final _sep = Platform.pathSeparator;

  @override
  void useScope(String scope) => _scope = scope;

  Future<Directory> _scopeDir() async {
    final base = await _directory.resolve();
    return Directory('${base.path}$_sep$_scope');
  }

  /// The photo folder, or null when the documents directory is unavailable
  /// (reports in SQLite must stay readable anyway).
  Future<Directory?> _scopeDirOrNull() async {
    try {
      return await _scopeDir();
    } on Object {
      return null;
    }
  }

  @override
  Future<List<VisiteDraft>> loadAll() async {
    await _importLegacyJson();
    final rows = await (_db.select(_db.localVisites)
          ..where((v) => v.ownerMatricule.equals(_scope)))
        .get();
    final root = await _scopeDirOrNull();
    final drafts = <VisiteDraft>[];
    for (final row in rows) {
      try {
        final draft = VisiteDraft.fromJson(
          jsonDecode(row.json) as Map<String, dynamic>,
        );
        drafts.add(
          root == null
              ? draft
              : draft.copyWith(
                  photo1: _rebase(root, draft.localId, draft.photo1),
                  photo2: _rebase(root, draft.localId, draft.photo2),
                ),
        );
      } on Object {
        // A row that no longer decodes is kept in the database (never
        // deleted silently) and skipped.
        continue;
      }
    }
    return drafts;
  }

  /// Phase-1 JSON drafts → SQLite (once per scope, idempotent).
  Future<void> _importLegacyJson() async {
    if (!_migrated.add(_scope)) return;
    final root = await _scopeDirOrNull();
    if (root == null || !root.existsSync()) return;
    await for (final entity in root.list()) {
      if (entity is! File || !entity.path.endsWith('.json')) continue;
      try {
        final draft = VisiteDraft.fromJson(
          jsonDecode(await entity.readAsString()) as Map<String, dynamic>,
        );
        final exists = await (_db.select(_db.localVisites)
              ..where((v) => v.localId.equals(draft.localId)))
            .getSingleOrNull();
        if (exists == null) await write(draft);
        await entity.rename('${entity.path}.migrated');
      } on Object {
        continue; // Corrupt legacy file: left untouched on disk.
      }
    }
  }

  /// The app container path can change (iOS update): absolute photo paths
  /// are re-attached to the report folder by file name.
  static VisitePhoto _rebase(Directory root, String localId, VisitePhoto p) {
    final path = p.localPath;
    if (path == null || File(path).existsSync()) return p;
    final name = path.split(RegExp(r'[\\/]')).last;
    final moved = File('${root.path}$_sep$localId$_sep$name');
    return moved.existsSync() ? p.copyWith(localPath: moved.path) : p;
  }

  /// Inserts with the current owner; an existing row keeps its owner (a
  /// write landing after a user switch can never move a report to another
  /// engineer's space).
  @override
  Future<void> write(VisiteDraft draft) {
    final row = LocalVisitesCompanion.insert(
      localId: draft.localId,
      ownerMatricule: _scope,
      numeroLocal: Value(draft.numeroLocal),
      urgenceRef: Value(draft.urgenceRef),
      serverId: Value(draft.serverId),
      status: draft.status.name,
      syncState: draft.syncState.name,
      updatedAt: draft.updatedAt,
      json: jsonEncode(draft.toJson()),
    );
    return _db.into(_db.localVisites).insert(
          row,
          onConflict: DoUpdate(
            (_) => row.copyWith(ownerMatricule: const Value.absent()),
          ),
        );
  }

  @override
  Future<void> delete(String localId) async {
    await _db.transaction(() async {
      await (_db.delete(_db.localVisites)
            ..where((v) => v.localId.equals(localId)))
          .go();
      await (_db.delete(_db.syncOperations)
            ..where((o) => o.localId.equals(localId)))
          .go();
    });
    final photos = Directory('${(await _scopeDir()).path}$_sep$localId');
    if (photos.existsSync()) await photos.delete(recursive: true);
  }

  @override
  Future<String> importPhoto(
      String localId, int slot, String sourcePath) async {
    final folder = Directory('${(await _scopeDir()).path}$_sep$localId');
    if (!folder.existsSync()) await folder.create(recursive: true);
    final name = sourcePath.split(RegExp(r'[\\/]')).last;
    final dot = name.lastIndexOf('.');
    final extension = dot > 0 ? name.substring(dot).toLowerCase() : '.jpg';
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final target = File('${folder.path}${_sep}photo_${slot}_$stamp$extension');
    final temp = File('${target.path}.tmp');
    await File(sourcePath).copy(temp.path);
    await temp.rename(target.path);
    return target.path;
  }

  @override
  Future<String> nextNumeroLocal(int year) async {
    final n = await _db.nextCounter('vp-$_scope-$year');
    return 'VP-$year-${n!.toString().padLeft(4, '0')}';
  }

  @override
  Future<String?> nextUrgenceRef(int year) async {
    final n = await _db.nextCounter('urg-$_scope-$year', max: 999);
    return n == null ? null : 'URG-$year-${n.toString().padLeft(3, '0')}';
  }
}

/// In-memory store for unit tests (no database, photos referenced in place).
class MemoryVisiteLocalStore implements VisiteLocalStore {
  final Map<String, Map<String, VisiteDraft>> _scopes = {};
  final Map<String, int> _counters = {};
  String _scope = '_anonymous';

  Map<String, VisiteDraft> get _drafts => _scopes.putIfAbsent(_scope, () => {});

  @override
  void useScope(String scope) => _scope = scope;

  @override
  Future<List<VisiteDraft>> loadAll() async => _drafts.values.toList();

  @override
  Future<void> write(VisiteDraft draft) async => _drafts[draft.localId] = draft;

  @override
  Future<void> delete(String localId) async => _drafts.remove(localId);

  @override
  Future<String> importPhoto(
          String localId, int slot, String sourcePath) async =>
      sourcePath;

  int _next(String key) => _counters[key] = (_counters[key] ?? 0) + 1;

  @override
  Future<String> nextNumeroLocal(int year) async =>
      'VP-$year-${_next('vp-$_scope-$year').toString().padLeft(4, '0')}';

  @override
  Future<String?> nextUrgenceRef(int year) async {
    final n = _next('urg-$_scope-$year');
    return n > 999 ? null : 'URG-$year-${n.toString().padLeft(3, '0')}';
  }
}
