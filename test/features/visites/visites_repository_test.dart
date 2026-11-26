import 'package:flutter_test/flutter_test.dart';
import 'package:visite_pre_rdex/src/core/network/api_failure.dart';
import 'package:visite_pre_rdex/src/core/security/session_scope.dart';
import 'package:visite_pre_rdex/src/features/visites/data/local/visite_local_store.dart';
import 'package:visite_pre_rdex/src/features/visites/data/visites_remote.dart';
import 'package:visite_pre_rdex/src/features/visites/data/visites_repository_impl.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/entities/visite.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/repositories/visites_repository.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/rules/engineer_completeness.dart';

import 'visite_rules_test.dart' show completeDraft;

/// Scripted server: records calls, can fail.
class _FakeRemote implements VisitesRemote {
  final List<String> calls = [];
  ApiFailure? failure;
  CompletenessStep? validationStep;
  int _id = 100;
  final List<int> _created = [];
  VisiteStatus serverState = VisiteStatus.brouillon;

  void _maybeFail() {
    final f = failure;
    if (f != null) throw f;
  }

  @override
  Future<CreatePlan> prepareCreate(VisiteDraft visite) async {
    calls.add('plan');
    _maybeFail();
    return (newVersion: false, knownIds: List<int>.of(_created));
  }

  @override
  Future<void> store(VisiteDraft visite, {required bool newVersion}) async {
    calls.add('store');
    _maybeFail();
    _created.add(_id++);
  }

  @override
  Future<RemoteVisiteRef?> findCreated(
    VisiteDraft visite,
    List<int> knownIds,
  ) async {
    final fresh = [
      for (final id in _created)
        if (!knownIds.contains(id)) id,
    ];
    if (fresh.isEmpty) return null;
    return (id: fresh.single, encryptId: 'enc${fresh.single}', numeroVisite: 1);
  }

  @override
  Future<VisiteStatus> serverStatus(String encryptId) async => serverState;

  @override
  Future<void> update(VisiteDraft visite) async {
    calls.add('update ${visite.encryptId}');
    _maybeFail();
  }

  @override
  Future<CompletenessStep?> validateEngineer(String encryptId) async {
    calls.add('validate $encryptId');
    _maybeFail();
    return validationStep;
  }

  @override
  Future<void> delete(String encryptId) async => calls.add('delete $encryptId');

  @override
  Future<VisiteDraft> download(
    VisiteSummary summary, {
    required String localId,
    required DateTime now,
  }) async {
    calls.add('download ${summary.id}');
    return completeDraft().copyWith(
      localId: localId,
      serverId: summary.id,
      encryptId: summary.encryptId,
      syncState: VisiteSyncState.synced,
      header: completeDraft().header.copyWith(refLettreCommande: 'SERVER'),
    );
  }

  @override
  Future<VisiteExistence> existence(String a, String s) async =>
      const VisiteExistence(exists: false);

  @override
  Future<VisitePage> fetchPage({
    required int page,
    required String search,
    required VisiteFilter filter,
  }) async =>
      const VisitePage(items: [], page: 1, lastPage: 1, total: 0);

  @override
  Future<VisitePrefill> prefill(String a, String s) async =>
      const VisitePrefill();
}

void main() {
  late _FakeRemote remote;
  late MemoryVisiteLocalStore store;
  late VisitesRepositoryImpl repo;

  setUp(() {
    remote = _FakeRemote();
    store = MemoryVisiteLocalStore();
    repo = VisitesRepositoryImpl(store, remote, SessionScope());
  });

  Future<VisiteDraft> localDraft() async {
    final created = await repo.createDraft(
      context: const VisiteContext(affaireCode: 'A', siteCode: 'S'),
      numeroVisite: 1,
    );
    final complete = completeDraft();
    return repo.saveLocal(
      created.copyWith(
        header: complete.header,
        blocs: complete.blocs,
        presences: complete.presences,
        checklist: complete.checklist,
      ),
    );
  }

  test('first send creates, then updates; synced only after the server ack',
      () async {
    final draft = await localDraft();
    expect(draft.syncState, VisiteSyncState.localOnly);

    final sent = await repo.send(draft.localId);
    expect(sent.serverId, 100);
    expect(sent.encryptId, 'enc100');
    expect(sent.syncState, VisiteSyncState.synced);

    final edited = await repo.saveLocal(
      sent.copyWith(header: sent.header.copyWith(autrePerspectif: 'x')),
    );
    expect(edited.syncState, VisiteSyncState.pending);
    await repo.send(draft.localId);
    expect(remote.calls, [
      'plan',
      'store',
      'update enc100',
      'update enc100',
    ]);
  });

  test('a failed send keeps every answer and records the error', () async {
    final draft = await localDraft();
    remote.failure = const ApiUnreachable('offline');

    await expectLater(
      repo.send(draft.localId),
      throwsA(
        isA<VisiteException>()
            .having((e) => e.messageKey, 'key', 'visites.error_network'),
      ),
    );
    final kept = (await repo.findLocal(draft.localId))!;
    expect(kept.syncState, VisiteSyncState.failed);
    expect(kept.syncError, 'visites.error_network');
    expect(kept.serverId, isNull);
    expect(kept.presences, draft.presences);
  });

  test('the backend business message (HTTP 400) is kept for display', () async {
    final draft = await localDraft();
    remote.failure = const ApiRejected(
      "Le compte rendu de l'examen de faisabilité existe pour cette affaire.",
      statusCode: 400,
    );
    await expectLater(
        repo.send(draft.localId), throwsA(isA<VisiteException>()));
    expect(
      (await repo.findLocal(draft.localId))!.syncError,
      contains('existe pour cette affaire'),
    );
  });

  test('an autosave with a stale copy never erases the server ids', () async {
    final draft = await localDraft();
    await repo.send(draft.localId);
    // The editor still holds the pre-send copy (no serverId).
    final saved = await repo.saveLocal(
      draft.copyWith(header: draft.header.copyWith(autrePerspectif: 'late')),
    );
    expect(saved.serverId, 100);
    expect(saved.encryptId, 'enc100');
    expect(saved.header.autrePerspectif, 'late');
    expect(saved.syncState, VisiteSyncState.pending);
  });

  test('unsent drafts are never deleted without explicit confirmation',
      () async {
    final draft = await localDraft();
    await expectLater(
      repo.deleteLocal(draft.localId),
      throwsA(isA<VisiteException>()),
    );
    expect(await repo.findLocal(draft.localId), isNotNull);
    await repo.deleteLocal(draft.localId, discardUnsent: true);
    expect(await repo.findLocal(draft.localId), isNull);
  });

  test('a download never overwrites a draft holding unsent changes', () async {
    final draft = await localDraft();
    final sent = await repo.send(draft.localId);
    await repo.saveLocal(
      sent.copyWith(header: sent.header.copyWith(refLettreCommande: 'LOCAL')),
    );
    final opened = await repo.openRemote(
      const VisiteSummary(
        id: 100,
        encryptId: 'enc100',
        affaireCode: 'A',
        siteCode: 'S',
        status: VisiteStatus.brouillon,
      ),
    );
    expect(opened.header.refLettreCommande, 'LOCAL');
    expect(remote.calls, isNot(contains('download 100')));
  });

  test('validation sends pending changes first, then marks "à valider"',
      () async {
    final draft = await localDraft();
    expect(await repo.validateEngineer(draft.localId), isNull);
    expect(remote.calls, ['plan', 'store', 'update enc100', 'validate enc100']);
    final validated = (await repo.findLocal(draft.localId))!;
    expect(validated.status, VisiteStatus.aValider);
    expect(validated.isEditable, isFalse);
    await expectLater(
      repo.saveLocal(validated),
      throwsA(isA<VisiteException>()),
      reason: 'a validated report is read-only on the device',
    );
  });

  test('an incomplete draft is reported locally without any request', () async {
    final draft = await repo.createDraft(
      context: const VisiteContext(affaireCode: 'A', siteCode: 'S'),
      numeroVisite: 1,
    );
    expect(
      await repo.validateEngineer(draft.localId),
      CompletenessStep.identification,
    );
    expect(remote.calls, isEmpty);
  });

  test('the server step is returned when it disagrees', () async {
    final draft = await localDraft();
    remote.validationStep = CompletenessStep.presences;
    expect(
      await repo.validateEngineer(draft.localId),
      CompletenessStep.presences,
    );
    expect(
        (await repo.findLocal(draft.localId))!.status, VisiteStatus.brouillon);
  });

  test('a send interrupted by a crash is unsent after restart', () async {
    final draft = await localDraft();
    await store.write(draft.copyWith(syncState: VisiteSyncState.uploading));

    final restarted = VisitesRepositoryImpl(store, remote, SessionScope());
    final loaded = (await restarted.findLocal(draft.localId))!;
    expect(loaded.syncState, VisiteSyncState.pending);
    expect(loaded.hasUnsentChanges, isTrue);
  });

  test('engineers sharing a device never see each other\'s drafts', () async {
    await repo.useAccount('A001');
    final a = await localDraft();
    await repo.useAccount('B002');
    expect(await repo.findLocal(a.localId), isNull);
    expect(await repo.watchLocal().first, isEmpty);
    await repo.useAccount('A001');
    expect(await repo.findLocal(a.localId), isNotNull);
  });

  test('server deletion is refused when the report was validated meanwhile',
      () async {
    final draft = await localDraft();
    await repo.send(draft.localId);
    remote.serverState = VisiteStatus.aValider;

    await expectLater(
      repo.deleteRemote(draft.localId),
      throwsA(isA<VisiteException>()),
    );
    expect(remote.calls, isNot(contains('delete enc100')));
    final kept = (await repo.findLocal(draft.localId))!;
    expect(kept.status, VisiteStatus.aValider);
  });

  test('a late autosave after a user switch is refused (no leak)', () async {
    await repo.useAccount('A001');
    final a = await localDraft();
    await repo.useAccount('B002');
    await expectLater(repo.saveLocal(a), throwsA(isA<VisiteException>()));
    expect(await repo.watchLocal().first, isEmpty);
  });

  test('a stale editor copy cannot undo linkAffaire', () async {
    final u = await repo.createEmergencyDraft(structureName: null);
    await repo.linkAffaire(
      u.localId,
      const VisiteContext(affaireCode: '0101', siteCode: '0001'),
    );
    // The editor still holds the URG context and autosaves.
    await repo.saveLocal(
      u.copyWith(header: u.header.copyWith(autrePerspectif: 'late')),
    );
    final saved = (await repo.findLocal(u.localId))!;
    expect(saved.context.affaireCode, '0101');
    expect(saved.needsAffaireLink, isFalse);
    expect(saved.header.autrePerspectif, 'late');
  });

  test('a validation refused by the server stays visible on the report',
      () async {
    final draft = await localDraft();
    remote.validationStep = CompletenessStep.dangers;
    await repo.validateEngineer(draft.localId);
    final kept = (await repo.findLocal(draft.localId))!;
    expect(kept.syncError, 'visites.error_validation_incomplete');
    expect(kept.status, VisiteStatus.brouillon);
  });
}
