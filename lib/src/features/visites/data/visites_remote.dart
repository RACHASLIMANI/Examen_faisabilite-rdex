import '../domain/entities/visite.dart';
import '../domain/repositories/visites_repository.dart';
import '../domain/rules/engineer_completeness.dart';

/// Server identifiers of a created visit.
typedef RemoteVisiteRef = ({int id, String encryptId, int numeroVisite});

/// What to do before calling `store`: which kind of creation, and the ids
/// already on the server for the affair/site (to recognise ours after).
typedef CreatePlan = ({bool newVersion, List<int> knownIds});

/// Server side of the visits (live API or demo simulation). Implementations
/// throw `ApiFailure` (network/HTTP) or [VisiteException] (business).
///
/// Creating a report is split in steps so the repository can persist its
/// progress between them (the backend `store` has no idempotency key):
/// [prepareCreate] → (persist plan) → [store] → [findCreated] → (persist
/// ids) → [update] with the full report.
abstract interface class VisitesRemote {
  Future<VisitePage> fetchPage({
    required int page,
    required String search,
    required VisiteFilter filter,
  });

  Future<VisiteExistence> existence(String affaireCode, String siteCode);

  Future<VisitePrefill> prefill(String affaireCode, String siteCode);

  /// Full report of [summary] as a synced draft.
  Future<VisiteDraft> download(
    VisiteSummary summary, {
    required String localId,
    required DateTime now,
  });

  /// Applies the backend creation rule. Throws [VisiteException]
  /// (`visites.error_already_exists`) when creation is refused.
  Future<CreatePlan> prepareCreate(VisiteDraft visite);

  /// Calls `store`. For a new version only the header and checklist are
  /// sent (the backend attaches attendees, blocs and photos of a new
  /// version to the first visit).
  Future<void> store(VisiteDraft visite, {required bool newVersion});

  /// The single record created since [knownIds] was taken, or null when
  /// none exists yet. Throws [VisiteException]
  /// (`visites.error_create_ambiguous`) when several appeared.
  Future<RemoteVisiteRef?> findCreated(VisiteDraft visite, List<int> knownIds);

  /// Replaces the whole report (the backend deletes and recreates the
  /// attendees, blocs and checklist rows).
  Future<void> update(VisiteDraft visite);

  /// Current validation state on the server.
  Future<VisiteStatus> serverStatus(String encryptId);

  /// Null when validated, otherwise the step the server reported.
  Future<CompletenessStep?> validateEngineer(String encryptId);

  Future<void> delete(String encryptId);
}
