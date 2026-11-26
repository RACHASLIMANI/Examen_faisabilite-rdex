import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

import '../di/environments.dart';

part 'app_database.g.dart';

/// Engineers who signed in online on this device (offline sign-in is only
/// possible for them). The password verifier lives in the keystore.
class LocalUsers extends Table {
  TextColumn get matricule => text()();
  TextColumn get profileJson => text()();
  DateTimeColumn get lastOnlineLogin => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {matricule};
}

/// Affairs downloaded for an engineer (browsable offline).
class CachedAffaires extends Table {
  TextColumn get ownerMatricule => text()();
  TextColumn get code => text()();
  TextColumn get json => text()();
  DateTimeColumn get syncedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {ownerMatricule, code};
}

/// Preliminary visit reports. The full report is stored as JSON
/// (`VisiteDraft`); indexed columns serve lists, filters and statistics.
class LocalVisites extends Table {
  TextColumn get localId => text()();
  TextColumn get ownerMatricule => text()();

  /// Local number `VP-AAAA-NNNN` (unique per engineer and year).
  TextColumn get numeroLocal => text().nullable()();

  /// Temporary affair reference of an emergency report `URG-AAAA-NNN`.
  TextColumn get urgenceRef => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  TextColumn get status => text()();
  TextColumn get syncState => text()();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get json => text()();

  @override
  Set<Column<Object>> get primaryKey => {localId};
}

/// Pending server operations, one active entry per report and operation.
class SyncOperations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get ownerMatricule => text()();
  TextColumn get localId => text()();

  /// `send` | `validate`.
  TextColumn get op => text()();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get lastAttemptAt => dateTime().nullable()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {localId, op},
      ];
}

/// Monotonic counters (`vp-<matricule>-<year>`, `urg-<matricule>-<year>`).
class Counters extends Table {
  TextColumn get key => text()();
  IntColumn get value => integer()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// Local SQLite database: the offline source of truth.
///
/// Migrations: bump [schemaVersion] and add a step in [migration]; never
/// drop a table holding user data.
@DriftDatabase(
  tables: [LocalUsers, CachedAffaires, LocalVisites, SyncOperations, Counters],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// Next value of [key], atomically (transaction): two calls never return
  /// the same number. Returns null once [max] is reached.
  Future<int?> nextCounter(String key, {int? max}) => transaction(() async {
        final row = await (select(counters)..where((c) => c.key.equals(key)))
            .getSingleOrNull();
        final next = (row?.value ?? 0) + 1;
        if (max != null && next > max) return null;
        await into(counters).insertOnConflictUpdate(
          CountersCompanion.insert(key: key, value: next),
        );
        return next;
      });
}

@module
abstract class DatabaseModule {
  /// File database in the app documents directory.
  @live
  @lazySingleton
  AppDatabase liveDatabase() => AppDatabase(
        LazyDatabase(() async {
          final dir = await getApplicationDocumentsDirectory();
          return NativeDatabase.createInBackground(
            File('${dir.path}${Platform.pathSeparator}rdex.sqlite'),
          );
        }),
      );

  /// DEMO ONLY — in-memory database (lost on restart).
  @demo
  @lazySingleton
  AppDatabase demoDatabase() => AppDatabase(NativeDatabase.memory());
}
