import 'package:injectable/injectable.dart';

import '../../../../core/demo/demo.dart';
import '../../../../core/di/environments.dart';
import '../../domain/entities/visite.dart';
import '../../domain/repositories/visites_repository.dart';
import '../../domain/rules/creation_decision.dart';
import '../../domain/rules/engineer_completeness.dart';
import '../visites_remote.dart';

/// DEMO ONLY — simulates the RDEX server in memory (nothing leaves the
/// device). Mirrors the backend rules: one report per affair/site unless the
/// central opinion is `Défavorable`, and the engineer completeness check.
@demo
@LazySingleton(as: VisitesRemote)
class DemoVisitesRemote implements VisitesRemote {
  final Map<int, VisiteDraft> _server = {};
  int _nextId = 1;

  /// Affairs whose central opinion is unfavourable (new version allowed).
  static const _defavorables = {'DEMO-2025-0921'};

  VisiteSummary _summary(VisiteDraft v) => VisiteSummary(
        id: v.serverId!,
        encryptId: v.encryptId!,
        affaireCode: v.context.affaireCode,
        siteCode: v.context.siteCode,
        status: v.status,
        numeroVisite: v.numeroVisite,
        affaireTitle: v.context.affaireTitle,
        clientName: v.context.clientName,
        structureName: v.context.structureName,
      );

  @override
  Future<VisitePage> fetchPage({
    required int page,
    required String search,
    required VisiteFilter filter,
  }) async {
    await demoLatency();
    final q = search.trim().toLowerCase();
    final items = [
      for (final v in _server.values.toList().reversed)
        if ((q.isEmpty ||
                v.context.affaireCode.toLowerCase().contains(q) ||
                v.context.siteCode.toLowerCase().contains(q)) &&
            switch (filter) {
              VisiteFilter.all => true,
              VisiteFilter.brouillon => v.status == VisiteStatus.brouillon,
              VisiteFilter.aValider => v.status == VisiteStatus.aValider,
              VisiteFilter.approuvee => v.status == VisiteStatus.approuvee,
              VisiteFilter.rejetee => v.status == VisiteStatus.rejetee,
            })
          _summary(v),
    ];
    return VisitePage(items: items, page: 1, lastPage: 1, total: items.length);
  }

  @override
  Future<VisiteExistence> existence(String affaire, String site) async {
    await demoLatency(150);
    final exists = _server.values.any(
      (v) => v.context.affaireCode == affaire && v.context.siteCode == site,
    );
    return VisiteExistence(
      exists: exists,
      avisCentral: _defavorables.contains(affaire)
          ? CreationDecision.avisDefavorable
          : null,
    );
  }

  @override
  Future<VisitePrefill> prefill(String affaire, String site) async {
    await demoLatency(150);
    return const VisitePrefill(
      clientName: 'Maître d’ouvrage (démo)',
      operationTitle: 'Opération (démo)',
      blocs: [
        VisiteBloc(
          designation: 'Bloc A (démo)',
          typologie: 'Béton Armé',
          emprise: '250',
          niveauBloc: '3',
          nombreBloc: '1',
        ),
      ],
    );
  }

  @override
  Future<VisiteDraft> download(
    VisiteSummary summary, {
    required String localId,
    required DateTime now,
  }) async {
    await demoLatency();
    final visite = _server[summary.id];
    if (visite == null) {
      throw const VisiteException('visites.error_not_found');
    }
    return visite.copyWith(
      localId: localId,
      syncState: VisiteSyncState.synced,
      lastSyncedAt: now,
    );
  }

  Iterable<VisiteDraft> _of(VisiteDraft v) => _server.values.where(
        (s) =>
            s.context.affaireCode == v.context.affaireCode &&
            s.context.siteCode == v.context.siteCode,
      );

  @override
  Future<CreatePlan> prepareCreate(VisiteDraft visite) async {
    await demoLatency(200);
    final kind = CreationDecision.decide(
      await existence(visite.context.affaireCode, visite.context.siteCode),
    );
    if (kind == CreationKind.bloquee) {
      throw const VisiteException('visites.error_already_exists');
    }
    return (
      newVersion: kind == CreationKind.nouvelleVersion,
      knownIds: [for (final s in _of(visite)) s.serverId!],
    );
  }

  @override
  Future<void> store(VisiteDraft visite, {required bool newVersion}) async {
    await demoLatency(500);
    final numero = _of(visite)
            .fold<int>(0, (m, v) => v.numeroVisite > m ? v.numeroVisite : m) +
        1;
    final id = _nextId++;
    _server[id] = visite.copyWith(
      serverId: id,
      encryptId: 'demo-$id',
      numeroVisite: numero,
      presences: const [],
      blocs: const [],
    );
  }

  @override
  Future<RemoteVisiteRef?> findCreated(
    VisiteDraft visite,
    List<int> knownIds,
  ) async {
    final created = [
      for (final s in _of(visite))
        if (!knownIds.contains(s.serverId)) s,
    ];
    if (created.isEmpty) return null;
    if (created.length > 1) {
      throw const VisiteException('visites.error_create_ambiguous');
    }
    final s = created.single;
    return (
      id: s.serverId!,
      encryptId: s.encryptId!,
      numeroVisite: s.numeroVisite,
    );
  }

  @override
  Future<VisiteStatus> serverStatus(String encryptId) async {
    for (final s in _server.values) {
      if (s.encryptId == encryptId) return s.status;
    }
    throw const VisiteException('visites.error_not_found');
  }

  @override
  Future<void> update(VisiteDraft visite) async {
    await demoLatency(500);
    final id = visite.serverId;
    if (id == null || !_server.containsKey(id)) {
      throw const VisiteException('visites.error_not_found');
    }
    _server[id] = visite;
  }

  @override
  Future<CompletenessStep?> validateEngineer(String encryptId) async {
    await demoLatency(500);
    final entry = _server.entries.firstWhere(
      (e) => e.value.encryptId == encryptId,
      orElse: () => throw const VisiteException('visites.error_not_found'),
    );
    final missing = EngineerCompleteness.firstMissing(entry.value);
    if (missing != null) return missing;
    _server[entry.key] = entry.value.copyWith(status: VisiteStatus.aValider);
    return null;
  }

  @override
  Future<void> delete(String encryptId) async {
    await demoLatency(300);
    _server.removeWhere((_, v) => v.encryptId == encryptId);
  }
}
