import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visite_pre_rdex/src/core/database/app_database.dart';
import 'package:visite_pre_rdex/src/core/network/api_failure.dart';
import 'package:visite_pre_rdex/src/core/security/session_scope.dart';
import 'package:visite_pre_rdex/src/features/synchronization/data/sync_engine.dart';
import 'package:visite_pre_rdex/src/features/visites/data/local/visite_local_store.dart';
import 'package:visite_pre_rdex/src/features/visites/data/visites_repository_impl.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/entities/visite.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/repositories/visites_repository.dart';

import '../../helpers/fake_visites_server.dart';
import '../visites/visite_rules_test.dart' show completeDraft;

void main() {
  late FakeVisitesServer server;
  late SessionScope session;
  late VisitesRepositoryImpl repo;
  late AppDatabase db;
  late SyncEngine engine;

  setUp(() async {
    server = FakeVisitesServer();
    session = SessionScope()..update(matricule: '012345', offline: false);
    db = AppDatabase(NativeDatabase.memory());
    repo = VisitesRepositoryImpl(MemoryVisiteLocalStore(), server, session);
    await repo.useAccount('012345');
    engine = SyncEngine(repo, db, session);
  });
  tearDown(() => db.close());

  Future<VisiteDraft> draft({String affaire = 'A', bool queue = false}) async {
    final d = await repo.createDraft(
      context: VisiteContext(affaireCode: affaire, siteCode: 'S'),
      numeroVisite: 1,
    );
    final c = completeDraft();
    var saved = await repo.saveLocal(
      d.copyWith(
        header: c.header,
        blocs: c.blocs,
        presences: c.presences,
        checklist: c.checklist,
      ),
    );
    if (queue) {
      session.update(matricule: '012345', offline: true);
      final outcome = await repo.requestValidation(saved.localId);
      expect(outcome, isA<ValidationQueued>());
      session.update(matricule: '012345', offline: false);
      saved = (await repo.findLocal(saved.localId))!;
    }
    return saved;
  }

  test('brouillon without validation is not pending work', () async {
    await draft();
    expect(await repo.pendingWork(), isEmpty);
  });

  test('validating online queues the report instead of sending it', () async {
    final d = await draft();
    // Online session (see setUp): nothing goes to the server on "Valider".
    expect(await repo.requestValidation(d.localId), isA<ValidationQueued>());
    expect(server.stores, 0);
    final queued = await repo.pendingWork();
    expect(queued.map((v) => v.localId), [d.localId]);
    expect(queued.single.isAwaitingSynchronization, isTrue);

    // "Synchroniser" then sends and validates it.
    final report = await engine.run();
    expect(report.sent, 1);
    expect(server.stores, 1);
    expect((await repo.findLocal(d.localId))!.isValidated, isTrue);
    expect(await repo.pendingWork(), isEmpty);
  });

  test('sends every pending report once, then nothing is left', () async {
    final a = await draft(queue: true);
    final b = await draft(affaire: 'B', queue: true);

    final report = await engine.run();

    expect(report.sent, 2);
    expect(report.failed, 0);
    expect(server.stores, 2);
    expect(
        (await repo.findLocal(a.localId))!.syncState, VisiteSyncState.synced);
    expect((await repo.findLocal(b.localId))!.serverId, isNotNull);
    expect(await repo.pendingWork(), isEmpty);
    expect(await db.select(db.syncOperations).get(), isEmpty);
  });

  test('offline session: nothing is sent', () async {
    await draft(queue: true);
    session.update(matricule: '012345', offline: true);
    final report = await engine.run();
    expect(report.stoppedBy, 'visites.error_offline_session');
    expect(server.calls, isEmpty);
  });

  test('server unreachable: run stops, report kept, attempt recorded',
      () async {
    final a = await draft(queue: true);
    server.failure = const ApiUnreachable('offline');

    final report = await engine.run();

    expect(report.stoppedBy, 'visites.error_network');
    final kept = (await repo.findLocal(a.localId))!;
    expect(kept.syncState, VisiteSyncState.failed);
    expect(kept.presences, isNotEmpty, reason: 'local data preserved');
    final op = (await db.select(db.syncOperations).get()).single;
    expect(op.localId, a.localId);
    expect(op.attempts, 1);
    expect(op.lastError, 'visites.error_network');
  });

  test('retry after a failure creates no duplicate', () async {
    final a = await draft(queue: true);
    server.failure = const ApiServerError('boom', statusCode: 503);
    await engine.run();
    server.failure = null;
    await engine.run();
    expect(server.stores, 1, reason: 'never a second store');
    expect(
        (await repo.findLocal(a.localId))!.syncState, VisiteSyncState.synced);
    expect(await db.select(db.syncOperations).get(), isEmpty);
  });

  test('an emergency report not linked to an affair is never sent', () async {
    final u = await repo.createEmergencyDraft(structureName: 'CDE ALGER');
    expect(u.urgenceRef, matches(RegExp(r'^URG-\d{4}-001$')));
    final report = await engine.run();
    expect(report.sent, 0);
    expect(server.calls, isEmpty);

    // Once linked to the real affair it is sent normally.
    await repo.linkAffaire(
      u.localId,
      const VisiteContext(affaireCode: '0101', siteCode: '0001'),
    );
    final linked = (await repo.findLocal(u.localId))!;
    expect(linked.urgenceRef, u.urgenceRef, reason: 'reference kept');
    final complete = completeDraft();
    await repo.saveLocal(
      linked.copyWith(
        header: complete.header,
        blocs: complete.blocs,
        presences: complete.presences,
        checklist: complete.checklist,
      ),
    );
    session.update(matricule: '012345', offline: true);
    await repo.requestValidation(u.localId);
    session.update(matricule: '012345', offline: false);
    await engine.run();
    expect(server.stores, 1);
  });

  test('validation requested offline is sent by the next run', () async {
    final a = await draft(queue: false);
    session.update(matricule: '012345', offline: true);
    final outcome = await repo.requestValidation(a.localId);
    expect(outcome, isA<ValidationQueued>());
    expect(
      (await repo.findLocal(a.localId))!.status,
      VisiteStatus.brouillon,
      reason: 'not validated before the server confirms',
    );

    session.update(matricule: '012345', offline: false);
    await engine.run();
    final validated = (await repo.findLocal(a.localId))!;
    expect(validated.status, VisiteStatus.aValider);
    expect(validated.validationPending, isFalse);
    expect(server.calls, containsAllInOrder(['store', 'update', 'validate']));
  });
}
