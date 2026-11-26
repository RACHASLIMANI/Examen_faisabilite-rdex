import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/di/environments.dart';
import '../../domain/entities/visite.dart';
import '../../domain/repositories/visites_repository.dart';
import '../../domain/rules/creation_decision.dart';
import '../../domain/rules/engineer_completeness.dart';
import '../visites_remote.dart';
import 'visite_mapper.dart';
import 'visites_api.dart';

/// [VisitesRemote] on the RDEX API, with client-side workarounds for known
/// backend behaviours (the backend itself is never modified):
/// - `store` only returns the plain id: the encrypted id needed by every
///   other route is read back from `visites-preliminaires?affaire&site`;
/// - for a new version (NumeroVisite > 1) `store` attaches attendees, blocs
///   and photos to the FIRST visit of the affair/site
///   (`VisitePreliminaireController.php:107-116`), and on a first visit it
///   ignores `distance` and attendee email/tel. Reports are therefore
///   created with their header and checklist only, then completed by an
///   `update` on the created record;
/// - there is no idempotency key: the ids present before `store` are
///   persisted by the repository, so a retry adopts the record a previous
///   attempt created instead of creating a duplicate.
@live
@LazySingleton(as: VisitesRemote)
class LiveVisitesRemote implements VisitesRemote {
  LiveVisitesRemote(this._api);

  final VisitesApi _api;

  static const _perPage = 20;

  @override
  Future<VisitePage> fetchPage({
    required int page,
    required String search,
    required VisiteFilter filter,
  }) async =>
      VisiteMapper.page(
        await _api.dashboard(
          page: page,
          perPage: _perPage,
          search: search.trim(),
          filterByEtat: filter.apiValue,
        ),
      );

  @override
  Future<VisiteExistence> existence(String affaire, String site) async {
    final json = await _api.exists(affaire, site);
    final data = json['data'];
    return VisiteMapper.existence(
      data is Map<String, dynamic> ? data : const {},
    );
  }

  @override
  Future<VisitePrefill> prefill(String affaire, String site) async =>
      VisiteMapper.prefill(await _api.prefill(affaire, site));

  @override
  Future<VisiteDraft> download(
    VisiteSummary summary, {
    required String localId,
    required DateTime now,
  }) async {
    final json = await _api.edit(summary.encryptId);
    final data = json['data'];
    if (data is! Map<String, dynamic>) {
      throw VisiteException(
        'visites.error_not_found',
        serverMessage: json['message'] as String?,
      );
    }
    VisitePrefill? prefill;
    try {
      prefill = await this.prefill(summary.affaireCode, summary.siteCode);
    } on Object {
      prefill = null; // Identification extras only; the report is complete.
    }
    return VisiteMapper.fromEdit(
      data: data,
      localId: localId,
      now: now,
      context: VisiteContext(
        affaireCode: summary.affaireCode,
        siteCode: summary.siteCode,
        affaireTitle: summary.affaireTitle,
        clientName: summary.clientName ?? prefill?.clientName,
        structureName: summary.structureName,
        operationTitle: prefill?.operationTitle,
        refBrd: prefill?.refBrd,
      ),
    ).copyWith(encryptId: summary.encryptId, serverId: summary.id);
  }

  @override
  Future<CreatePlan> prepareCreate(VisiteDraft visite) async {
    final affaire = visite.context.affaireCode;
    final site = visite.context.siteCode;
    // Decided at send time: the situation may have changed since the draft
    // was created (another report sent, new central opinion).
    final kind = CreationDecision.decide(await existence(affaire, site));
    if (kind == CreationKind.bloquee) {
      throw const VisiteException('visites.error_already_exists');
    }
    final known = await _versions(affaire, site);
    return (
      newVersion: kind == CreationKind.nouvelleVersion,
      knownIds: [for (final v in known) v.id],
    );
  }

  /// `store` receives the header and checklist only: attendees, blocs and
  /// photos always go through the `update` that follows. This avoids the
  /// new-version bug (they would be attached to the first visit) and the
  /// first-visit gaps (`store` ignores `distance` and attendee email/tel).
  @override
  Future<void> store(VisiteDraft visite, {required bool newVersion}) async {
    final body = visite.copyWith(
      presences: const [],
      blocs: const [],
      photo1: const VisitePhoto(),
      photo2: const VisitePhoto(),
    );
    await _api.store(await _formData(body, update: false));
  }

  /// The backend `store` answer cannot identify a new version (it returns
  /// the first visit's id), and another engineer may create a version at
  /// the same time: the created record is the one id that was not there
  /// before. Several new ids → ambiguous, nothing is updated.
  @override
  Future<RemoteVisiteRef?> findCreated(
    VisiteDraft visite,
    List<int> knownIds,
  ) async {
    final known = knownIds.toSet();
    final created = [
      for (final v in await _versions(
        visite.context.affaireCode,
        visite.context.siteCode,
      ))
        if (!known.contains(v.id) && v.encryptId.isNotEmpty) v,
    ];
    if (created.isEmpty) return null;
    if (created.length > 1) {
      throw const VisiteException('visites.error_create_ambiguous');
    }
    final v = created.single;
    return (id: v.id, encryptId: v.encryptId, numeroVisite: v.numeroVisite);
  }

  @override
  Future<VisiteStatus> serverStatus(String encryptId) async {
    final json = await _api.edit(encryptId);
    final data = json['data'];
    if (data is! Map<String, dynamic>) {
      throw const VisiteException('visites.error_not_found');
    }
    return VisiteMapper.fromEdit(
      data: data,
      localId: '',
      now: DateTime.now(),
      context: const VisiteContext(affaireCode: '', siteCode: ''),
    ).status;
  }

  @override
  Future<void> update(VisiteDraft visite) async {
    final encryptId = visite.encryptId;
    if (encryptId == null || visite.serverId == null) {
      throw const VisiteException('visites.error_not_found');
    }
    await _api.update(encryptId, await _formData(visite, update: true));
  }

  @override
  Future<CompletenessStep?> validateEngineer(String encryptId) async {
    final json = await _api.validerIngenieur(encryptId);
    final data = json['data'];
    if (data is Map && data['check'] == true) return null;
    final step =
        data is Map ? CompletenessStep.fromBackend(data['step']) : null;
    return step ?? CompletenessStep.identification;
  }

  @override
  Future<void> delete(String encryptId) => _api.delete(encryptId);

  /// Server visits of the affair/site, latest first (`orderByDesc('id')`).
  Future<List<VisiteSummary>> _versions(String affaire, String site) async {
    final json = await _api.byAffaireSite(affaire, site);
    final data = json['data'];
    final rows = data is Map ? data['visites'] : null;
    return [
      if (rows is List)
        for (final row in rows)
          if (row is Map<String, dynamic>) VisiteMapper.summary(row),
    ].where((v) => v.affaireCode == affaire && v.siteCode == site).toList();
  }

  static Future<FormData> _formData(
    VisiteDraft visite, {
    required bool update,
  }) async {
    final form = FormData()
      ..fields.addAll(VisiteMapper.fields(visite, update: update));
    for (final entry
        in VisiteMapper.photoFiles(visite, update: update).entries) {
      form.files.add(
        MapEntry(entry.key, await MultipartFile.fromFile(entry.value)),
      );
    }
    return form;
  }
}
