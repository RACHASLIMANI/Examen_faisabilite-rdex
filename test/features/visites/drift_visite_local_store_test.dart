import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visite_pre_rdex/src/core/database/app_database.dart';
import 'package:visite_pre_rdex/src/features/visites/data/local/visite_local_store.dart';

import 'visite_rules_test.dart' show completeDraft;

class _Dir implements VisitesDirectory {
  _Dir(this.dir);

  final Directory dir;

  @override
  Future<Directory> resolve() async => dir;
}

void main() {
  late Directory dir;
  late File dbFile;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('visites_db_test');
    dbFile = File('${dir.path}${Platform.pathSeparator}rdex.sqlite');
  });
  tearDown(() => dir.deleteSync(recursive: true));

  Future<(AppDatabase, DriftVisiteLocalStore)> open(
      [String scope = 'A001']) async {
    final db = AppDatabase(NativeDatabase(dbFile));
    final store = DriftVisiteLocalStore(db, _Dir(dir))..useScope(scope);
    return (db, store);
  }

  test('reports survive closing and reopening the database (restart)',
      () async {
    final (db, store) = await open();
    final draft = completeDraft().copyWith(
      localId: 'abc',
      numeroLocal: 'VP-2026-0001',
      validationPending: true,
    );
    await store.write(draft);
    await db.close();

    final (db2, store2) = await open();
    final loaded = await store2.loadAll();
    expect(loaded.single, draft);
    final row = await db2.select(db2.localVisites).getSingle();
    expect(row.ownerMatricule, 'A001');
    expect(row.numeroLocal, 'VP-2026-0001');
    expect(row.status, 'brouillon');
    await db2.close();
  });

  test('writing the same report twice updates it (no duplicate)', () async {
    final (db, store) = await open();
    final draft = completeDraft().copyWith(localId: 'abc');
    await store.write(draft);
    await store.write(draft.copyWith(numeroVisite: 2));
    expect(await store.loadAll(), hasLength(1));
    expect((await store.loadAll()).single.numeroVisite, 2);
    await db.close();
  });

  test('engineers sharing the device see only their own reports', () async {
    final (db, store) = await open();
    await store.write(completeDraft().copyWith(localId: 'a'));
    store.useScope('B002');
    expect(await store.loadAll(), isEmpty);
    await db.close();
  });

  test('phase-1 JSON drafts are imported once and kept on disk', () async {
    final scope = Directory('${dir.path}${Platform.pathSeparator}A001')
      ..createSync(recursive: true);
    final legacy = completeDraft().copyWith(localId: 'legacy');
    final file = File('${scope.path}${Platform.pathSeparator}legacy.json')
      ..writeAsStringSync(jsonEncode(legacy.toJson()));
    final broken = File('${scope.path}${Platform.pathSeparator}broken.json')
      ..writeAsStringSync('{not json');

    final (db, store) = await open();
    expect((await store.loadAll()).single.localId, 'legacy');
    expect(file.existsSync(), isFalse);
    expect(File('${file.path}.migrated').existsSync(), isTrue);
    expect(broken.existsSync(), isTrue, reason: 'never deleted');
    // Second load: no second import.
    expect(await store.loadAll(), hasLength(1));
    await db.close();
  });

  test('local numbers are sequential per engineer and year', () async {
    final (db, store) = await open();
    expect(await store.nextNumeroLocal(2026), 'VP-2026-0001');
    expect(await store.nextNumeroLocal(2026), 'VP-2026-0002');
    expect(await store.nextNumeroLocal(2027), 'VP-2027-0001');
    store.useScope('B002');
    expect(await store.nextNumeroLocal(2026), 'VP-2026-0001');
    await db.close();
  });

  test('emergency references are unique, 001 to 999, even concurrently',
      () async {
    final (db, store) = await open();
    final refs = await Future.wait([
      for (var i = 0; i < 25; i++) store.nextUrgenceRef(2026),
    ]);
    expect(refs.toSet(), hasLength(25));
    expect(refs, contains('URG-2026-001'));
    expect(refs, contains('URG-2026-025'));

    await db.into(db.counters).insertOnConflictUpdate(
          CountersCompanion.insert(key: 'urg-A001-2026', value: 998),
        );
    expect(await store.nextUrgenceRef(2026), 'URG-2026-999');
    expect(await store.nextUrgenceRef(2026), isNull, reason: 'limit 999');
    await db.close();
  });

  test('photos are copied atomically and deleted with the report', () async {
    final source = File('${dir.path}${Platform.pathSeparator}src.jpg')
      ..writeAsBytesSync([1, 2, 3]);
    final (db, store) = await open();
    final path = await store.importPhoto('abc', 1, source.path);
    expect(File(path).readAsBytesSync(), [1, 2, 3]);
    expect(path, endsWith('.jpg'));
    expect(
      dir
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => f.path.endsWith('.tmp')),
      isEmpty,
    );
    await store.write(completeDraft().copyWith(localId: 'abc'));
    await store.delete('abc');
    expect(File(path).existsSync(), isFalse);
    expect(await store.loadAll(), isEmpty);
    await db.close();
  });

  test('a write after a user switch never changes the owner', () async {
    final (db, store) = await open();
    final draft = completeDraft().copyWith(localId: 'a1');
    await store.write(draft);
    store.useScope('B002');
    await store.write(draft.copyWith(numeroVisite: 3)); // late write
    final row = await db.select(db.localVisites).getSingle();
    expect(row.ownerMatricule, 'A001');
    expect(await store.loadAll(), isEmpty, reason: 'not in B space');
    await db.close();
  });
}
