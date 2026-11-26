import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:injectable/injectable.dart';

import '../../../core/network/api_failure.dart';
import '../../../core/security/session_scope.dart';
import '../domain/entities/visite.dart';
import '../domain/repositories/visites_repository.dart';
import '../domain/rules/engineer_completeness.dart';
import '../domain/rules/visite_factory.dart';
import 'local/visite_local_store.dart';
import 'visites_remote.dart';

/// Local-first implementation shared by the demo and live environments:
/// drafts live in [VisiteLocalStore] (one space per engineer); [VisitesRemote]
/// is the server.
///
/// Guarantees:
/// - a draft is `synced` only after the server answered 2xx for the content
///   it holds; any failure (network, HTTP, missing photo file, crash)
///   leaves it unsent with the error, and `uploading` found at start-up
///   becomes `pending`;
/// - a download never overwrites a draft holding unsent changes;
/// - creating a report is resumable: the ids present before `store` are
///   persisted, so a retry adopts the record already created (no
///   duplicate, never someone else's record);
/// - two locks per draft: network operations are serialized, while local
///   writes (autosave) never wait for the network.
@LazySingleton(as: VisitesRepository)
class VisitesRepositoryImpl implements VisitesRepository {
  VisitesRepositoryImpl(this._local, this._remote, this._session);

  final VisiteLocalStore _local;
  final VisitesRemote _remote;
  final SessionScope _session;

  final StreamController<List<VisiteDraft>> _changes =
      StreamController<List<VisiteDraft>>.broadcast();
  Map<String, VisiteDraft>? _cache;
  final Map<String, Future<void>> _netLocks = {};
  final Map<String, Future<void>> _writeLocks = {};
  final Random _random = Random.secure();
  String? _scope;

  // ------------------------------------------------------------- plumbing

  Future<Map<String, VisiteDraft>> _drafts() async {
    final cached = _cache;
    if (cached != null) return cached;
    final loaded = <String, VisiteDraft>{};
    for (var d in await _local.loadAll()) {
      if (d.syncState == VisiteSyncState.uploading) {
        // Interrupted send (app killed): unsent, must be sent again.
        d = d.copyWith(syncState: VisiteSyncState.pending);
        await _local.write(d);
      }
      loaded[d.localId] = d;
    }
    return _cache = loaded;
  }

  List<VisiteDraft> _sorted(Map<String, VisiteDraft> drafts) =>
      drafts.values.toList()
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

  Future<void> _emit() async => _changes.add(_sorted(await _drafts()));

  static Future<T> _serial<T>(
    Map<String, Future<void>> locks,
    String key,
    Future<T> Function() action,
  ) {
    final previous = locks[key] ?? Future<void>.value();
    final result = previous.then((_) => action());
    locks[key] = result.then<void>((_) {}, onError: (_) {});
    return result;
  }

  Future<T> _net<T>(String localId, Future<T> Function() action) =>
      _serial(_netLocks, localId, action);

  /// Read-modify-write of the stored draft (short, never waits on network).
  Future<VisiteDraft> _mutate(
    String localId,
    VisiteDraft Function(VisiteDraft current) change,
  ) =>
      _serial(_writeLocks, localId, () async {
        final current = (await _drafts())[localId];
        if (current == null) {
          throw const VisiteException('visites.error_not_found');
        }
        return _put(change(current));
      });

  Future<VisiteDraft> _put(VisiteDraft draft) async {
    await _local.write(draft);
    (await _drafts())[draft.localId] = draft;
    await _emit();
    return draft;
  }

  Future<VisiteDraft> _current(String localId) async {
    final d = (await _drafts())[localId];
    if (d == null) throw const VisiteException('visites.error_not_found');
    return d;
  }

  String _newLocalId() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
        '${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
  }

  // ---------------------------------------------------------------- local

  @override
  Future<void> useAccount(String? matricule) async {
    final scope = (matricule == null || matricule.trim().isEmpty)
        ? '_anonymous'
        : matricule.trim().replaceAll(RegExp('[^A-Za-z0-9_-]'), '_');
    if (scope == _scope) return;
    // Let writes and sends of the previous engineer finish in their own
    // space before switching (never written into the next user's space).
    await Future.wait([..._netLocks.values, ..._writeLocks.values]);
    _scope = scope;
    _local.useScope(scope);
    _cache = null;
    await _emit();
  }

  @override
  Stream<List<VisiteDraft>> watchLocal() async* {
    yield _sorted(await _drafts());
    yield* _changes.stream;
  }

  @override
  Future<VisiteDraft?> findLocal(String localId) async =>
      (await _drafts())[localId];

  /// Saves the editable content of [draft]. Server-owned fields (ids,
  /// version, status, sync bookkeeping) always come from the stored draft,
  /// so a stale editor copy can never erase what the server returned.
  @override
  Future<VisiteDraft> saveLocal(VisiteDraft draft) =>
      _serial(_writeLocks, draft.localId, () async {
        final current = (await _drafts())[draft.localId];
        // Not in the current engineer's space (deleted, or a late autosave
        // after a user switch): never re-inserted from an editor copy.
        if (current == null) {
          throw const VisiteException('visites.error_not_found');
        }
        if (!current.isEditable) {
          throw const VisiteException('visites.error_not_editable');
        }
        return _put(
          current.copyWith(
            header: draft.header,
            presences: draft.presences,
            blocs: draft.blocs,
            checklist: draft.checklist,
            photo1: _photo(current.photo1, draft.photo1),
            photo2: _photo(current.photo2, draft.photo2),
            // Affair and site are owned by the repository (creation,
            // linkAffaire): a stale editor copy cannot undo a link.
            context: draft.context.copyWith(
              affaireCode: current.context.affaireCode,
              siteCode: current.context.siteCode,
              refBrd: current.context.refBrd,
            ),
            updatedAt: DateTime.now(),
            syncState: current.syncState == VisiteSyncState.localOnly
                ? VisiteSyncState.localOnly
                : VisiteSyncState.pending,
          ),
        );
      });

  /// Same file as stored: keep the stored `changed` flag (an editor copy
  /// older than the last send would re-upload an already sent photo).
  static VisitePhoto _photo(VisitePhoto stored, VisitePhoto edited) =>
      edited.localPath == stored.localPath &&
              edited.remoteUrl == stored.remoteUrl
          ? stored
          : edited;

  @override
  Future<String> storePhoto(String localId, int slot, String sourcePath) =>
      _local.importPhoto(localId, slot, sourcePath);

  @override
  Future<void> deleteLocal(String localId, {bool discardUnsent = false}) =>
      _net(localId, () async {
        final draft = (await _drafts())[localId];
        if (draft == null) return;
        if (draft.hasUnsentChanges && !discardUnsent) {
          throw const VisiteException('visites.error_unsent_changes');
        }
        await _local.delete(localId);
        (await _drafts()).remove(localId);
        await _emit();
      });

  @override
  Future<VisiteDraft> createDraft({
    required VisiteContext context,
    required int numeroVisite,
    VisitePrefill? prefill,
  }) async {
    final now = DateTime.now();
    final draft = VisiteFactory.newDraft(
      localId: _newLocalId(),
      context: context,
      now: now,
      numeroVisite: numeroVisite,
      prefill: prefill,
    );
    return _put(
      draft.copyWith(numeroLocal: await _local.nextNumeroLocal(now.year)),
    );
  }

  @override
  Future<VisiteDraft> createEmergencyDraft({
    required String? structureName,
  }) async {
    final now = DateTime.now();
    final ref = await _local.nextUrgenceRef(now.year);
    if (ref == null) throw const VisiteException('visites.error_urgence_full');
    final draft = VisiteFactory.newDraft(
      localId: _newLocalId(),
      context: VisiteContext(
        affaireCode: ref,
        siteCode: '',
        structureName: structureName,
      ),
      now: now,
    );
    return _put(
      draft.copyWith(
        urgenceRef: ref,
        numeroLocal: await _local.nextNumeroLocal(now.year),
      ),
    );
  }

  @override
  Future<VisiteDraft> linkAffaire(String localId, VisiteContext context) =>
      _net(localId, () async {
        final draft = await _current(localId);
        if (!draft.needsAffaireLink || draft.serverId != null) {
          throw const VisiteException('visites.error_not_editable');
        }
        return _mutate(
          localId,
          (c) => c.copyWith(
            context: context.copyWith(
              structureName: context.structureName ?? c.context.structureName,
            ),
            syncState: VisiteSyncState.localOnly,
            syncError: null,
            updatedAt: DateTime.now(),
          ),
        );
      });

  @override
  Future<ValidationOutcome> requestValidation(String localId) async {
    final draft = await _current(localId);
    final missing = EngineerCompleteness.firstMissing(draft);
    if (missing != null) return ValidationIncomplete(missing);
    if (draft.needsAffaireLink) {
      throw const VisiteException('visites.error_link_required');
    }
    // User decision 2026-11-12: a validated report is never sent straight
    // away, online or not. It is queued and listed on the Synchronization
    // page, where "Synchroniser" sends it (and validates it on the server).
    return _queueValidation(localId);
  }

  Future<ValidationOutcome> _queueValidation(String localId) async {
    await _mutate(localId, (c) => c.copyWith(validationPending: true));
    return const ValidationQueued();
  }

  @override
  Future<List<VisiteDraft>> pendingWork() async => [
        for (final d in (await _drafts()).values)
          if (d.isAwaitingSynchronization) d,
      ];

  // --------------------------------------------------------------- remote

  @override
  Future<VisitePage> fetchPage({
    int page = 1,
    String search = '',
    VisiteFilter filter = VisiteFilter.all,
  }) =>
      _guard(
        () => _remote.fetchPage(page: page, search: search, filter: filter),
      );

  @override
  Future<VisiteExistence> checkExistence(String affaire, String site) =>
      _guard(() => _remote.existence(affaire, site));

  @override
  Future<VisitePrefill> fetchPrefill(String affaire, String site) =>
      _guard(() => _remote.prefill(affaire, site));

  @override
  Future<VisiteDraft> openRemote(VisiteSummary summary) async {
    VisiteDraft? existing() {
      for (final d in _cache?.values ?? const <VisiteDraft>[]) {
        if (d.serverId == summary.id) return d;
      }
      return null;
    }

    await _drafts();
    final localId = existing()?.localId ?? _newLocalId();
    return _net(localId, () async {
      final before = existing();
      if (before != null && before.hasUnsentChanges) return before;
      final downloaded = await _guard(
        () => _remote.download(summary, localId: localId, now: DateTime.now()),
      );
      return _serial(_writeLocks, localId, () async {
        // Re-checked under the write lock: an autosave may have landed
        // during the download.
        final current = (await _drafts())[localId];
        if (current != null && current.hasUnsentChanges) return current;
        return _put(
          downloaded.copyWith(
            // Photos taken on this device stay usable while on disk.
            photo1: current?.photo1.localPath != null
                ? downloaded.photo1
                    .copyWith(localPath: current!.photo1.localPath)
                : downloaded.photo1,
            photo2: current?.photo2.localPath != null
                ? downloaded.photo2
                    .copyWith(localPath: current!.photo2.localPath)
                : downloaded.photo2,
            createdAt: current?.createdAt ?? downloaded.createdAt,
          ),
        );
      });
    });
  }

  @override
  Future<VisiteDraft> send(String localId) =>
      _net(localId, () => _sendUnlocked(localId));

  Future<VisiteDraft> _sendUnlocked(String localId) async {
    final start = await _current(localId);
    if (!start.isEditable) {
      throw const VisiteException('visites.error_not_editable');
    }
    if (start.needsAffaireLink) {
      throw const VisiteException('visites.error_link_required');
    }
    await _mutate(
      localId,
      (c) => c.copyWith(syncState: VisiteSyncState.uploading, syncError: null),
    );
    try {
      if (start.serverId == null || start.encryptId == null) {
        await _create(localId);
      }
      // The full report as stored right now (edits made meanwhile included).
      final sent = await _current(localId);
      await _guard(() => _remote.update(sent));
      return await _mutate(localId, (c) {
        final changedMeanwhile = c.updatedAt.isAfter(sent.updatedAt);
        return c.copyWith(
          photo1: c.photo1 == sent.photo1
              ? c.photo1.copyWith(changed: false)
              : c.photo1,
          photo2: c.photo2 == sent.photo2
              ? c.photo2.copyWith(changed: false)
              : c.photo2,
          syncState: changedMeanwhile
              ? VisiteSyncState.pending
              : VisiteSyncState.synced,
          syncError: null,
          lastSyncedAt: DateTime.now(),
        );
      });
    } on Object catch (error) {
      final failure = switch (error) {
        VisiteException() => error,
        FileSystemException() =>
          const VisiteException('visites.error_photo_missing'),
        _ => const VisiteException('visites.error_generic'),
      };
      await _mutate(
        localId,
        (c) => c.copyWith(
          syncState: VisiteSyncState.failed,
          syncError: failure.serverMessage ?? failure.messageKey,
        ),
      );
      throw failure;
    }
  }

  /// Resumable creation: plan (persisted) → store → find the created
  /// record → persist its ids. Photos are then uploaded by the update.
  Future<void> _create(String localId) async {
    var draft = await _current(localId);
    var known = draft.createKnownIds;
    RemoteVisiteRef? created;
    if (known != null) {
      // A previous attempt may have reached the server.
      created = await _guard(() => _remote.findCreated(draft, known!));
    }
    if (created == null) {
      if (known == null) {
        final plan = await _guard(() => _remote.prepareCreate(draft));
        draft = await _mutate(
          localId,
          (c) => c.copyWith(
            createKnownIds: plan.knownIds,
            createAsNewVersion: plan.newVersion,
          ),
        );
        known = plan.knownIds;
      }
      await _guard(
        () => _remote.store(draft, newVersion: draft.createAsNewVersion),
      );
      final ids = known;
      created = await _guard(() => _remote.findCreated(draft, ids));
      if (created == null) {
        throw const VisiteException('visites.error_created_not_found');
      }
    }
    final ref = created;
    await _mutate(
      localId,
      (c) => c.copyWith(
        serverId: ref.id,
        encryptId: ref.encryptId,
        numeroVisite: ref.numeroVisite,
        createKnownIds: null,
        photo1: c.photo1.copyWith(
          changed: c.photo1.changed || c.photo1.localPath != null,
        ),
        photo2: c.photo2.copyWith(
          changed: c.photo2.changed || c.photo2.localPath != null,
        ),
      ),
    );
  }

  @override
  Future<CompletenessStep?> validateEngineer(String localId) =>
      _net(localId, () async {
        var draft = await _current(localId);
        final local = EngineerCompleteness.firstMissing(draft);
        if (local != null) return local;
        // The server validates what it holds: send pending changes first.
        if (draft.hasUnsentChanges || draft.encryptId == null) {
          draft = await _sendUnlocked(localId);
        }
        final validated = draft;
        final step = await _guard(
          () => _remote.validateEngineer(validated.encryptId!),
        );
        if (step != null) {
          // Persisted on the report (visible after restart).
          await _mutate(
            localId,
            (c) => c.copyWith(
              validationPending: false,
              syncError: 'visites.error_validation_incomplete',
            ),
          );
          return step;
        }
        await _mutate(localId, (c) {
          // Edits typed during the validation request were not part of the
          // validated report: kept on the device and flagged.
          final lateEdits = c.updatedAt.isAfter(validated.updatedAt);
          return c.copyWith(
            status: VisiteStatus.aValider,
            validationPending: false,
            dateValidationIngenieur: DateTime.now().toIso8601String(),
            syncError:
                lateEdits ? 'visites.error_changes_after_validation' : null,
          );
        });
        return null;
      });

  @override
  Future<void> deleteRemote(String localId) => _net(localId, () async {
        final draft = (await _drafts())[localId];
        if (draft == null) return;
        if (draft.status != VisiteStatus.brouillon) {
          throw const VisiteException('visites.error_not_editable');
        }
        final encryptId = draft.encryptId;
        if (encryptId != null) {
          // The backend deletes without any status guard: check it first.
          final status = await _guard(() => _remote.serverStatus(encryptId));
          if (status != VisiteStatus.brouillon) {
            await _mutate(localId, (c) => c.copyWith(status: status));
            throw const VisiteException('visites.error_not_editable');
          }
          await _guard(() => _remote.delete(encryptId));
        }
        await _local.delete(localId);
        (await _drafts()).remove(localId);
        await _emit();
      });

  /// Network and HTTP failures become [VisiteException]; the backend
  /// business message (HTTP 400 `{message}`) is kept for display. 5xx
  /// details are never shown (they may contain internal information).
  Future<T> _guard<T>(Future<T> Function() call) async {
    // Offline session ("Se connecter hors ligne"): never call the server.
    if (_session.offline) {
      throw const VisiteException('visites.error_offline_session');
    }
    try {
      return await call();
    } on ApiFailure catch (failure) {
      throw switch (failure) {
        ApiUnreachable() ||
        ApiTimeout() =>
          const VisiteException('visites.error_network'),
        ApiUnauthorized() => const VisiteException('visites.error_session'),
        ApiForbidden() => const VisiteException('visites.error_forbidden'),
        ApiNotConfigured() =>
          const VisiteException('visites.error_not_configured'),
        ApiServerError() => const VisiteException('visites.error_server'),
        ApiRejected(:final message) ||
        ApiValidation(:final message) ||
        ApiConflict(:final message) =>
          VisiteException('visites.error_rejected', serverMessage: message),
        ApiCancelled() ||
        ApiUnexpected() =>
          const VisiteException('visites.error_generic'),
      };
    }
  }
}
