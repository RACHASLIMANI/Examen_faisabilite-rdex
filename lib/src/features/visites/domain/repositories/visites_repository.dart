import '../entities/visite.dart';
import '../rules/engineer_completeness.dart';

/// Server list filter (`visites-dashboard?filter_by_etat=`). Any other value
/// returns every visit.
enum VisiteFilter {
  all('tous'),
  brouillon('non_valide'),
  aValider('valide'),
  approuvee('approuve'),
  rejetee('rejete');

  const VisiteFilter(this.apiValue);

  final String apiValue;
}

/// Preliminary visits: local drafts (offline, autosaved) plus the RDEX
/// server. Local drafts are never deleted or overwritten by a download
/// while they hold unsent changes.
abstract interface class VisitesRepository {
  /// Selects the signed-in engineer: drafts are stored per matricule, so an
  /// engineer never sees (or sends) another engineer's drafts on a shared
  /// device. Call before reading drafts.
  Future<void> useAccount(String? matricule);

  /// Local drafts of the current engineer, most recently updated first.
  Stream<List<VisiteDraft>> watchLocal();

  Future<VisiteDraft?> findLocal(String localId);

  /// Persists a draft (autosave). A synced draft becomes `pending`.
  Future<VisiteDraft> saveLocal(VisiteDraft draft);

  /// Stores a photo in the app documents directory and returns its path.
  Future<String> storePhoto(String localId, int slot, String sourcePath);

  /// Removes a local draft. Refused while it holds unsent changes unless
  /// [discardUnsent] is true (explicit user confirmation).
  Future<void> deleteLocal(String localId, {bool discardUnsent = false});

  Future<VisitePage> fetchPage({
    int page = 1,
    String search = '',
    VisiteFilter filter = VisiteFilter.all,
  });

  Future<VisiteExistence> checkExistence(String affaireCode, String siteCode);

  Future<VisitePrefill> fetchPrefill(String affaireCode, String siteCode);

  /// Creates the local draft of a new visit (no server call), with its
  /// local number.
  Future<VisiteDraft> createDraft({
    required VisiteContext context,
    required int numeroVisite,
    VisitePrefill? prefill,
  });

  /// Emergency report ("Cas d'urgence"): no existing affair. Gets a unique
  /// temporary reference `URG-AAAA-NNN`. Throws [VisiteException]
  /// (`visites.error_urgence_full`) after 999 in a year.
  Future<VisiteDraft> createEmergencyDraft({required String? structureName});

  /// Links an emergency report to the real affair/site, which makes it
  /// sendable (the backend requires an existing affair).
  Future<VisiteDraft> linkAffaire(String localId, VisiteContext context);

  /// Engineer validation requested from the UI. Offline (or server
  /// unreachable) the request is queued and sent by the synchronization;
  /// the report only becomes "Validée" once the server confirms.
  Future<ValidationOutcome> requestValidation(String localId);

  /// Reports with work for the server: unsent changes or a queued
  /// validation (emergency reports not yet linked excluded).
  Future<List<VisiteDraft>> pendingWork();

  /// Downloads a server visit into a local draft. If a local draft of the
  /// same visit holds unsent changes, it is returned untouched.
  Future<VisiteDraft> openRemote(VisiteSummary summary);

  /// Sends the full report (store, or update when it already exists) and
  /// returns the acknowledged draft. Throws [VisiteException] on failure;
  /// the draft is then kept with `failed` state and the error message.
  Future<VisiteDraft> send(String localId);

  /// Engineer validation. Returns null when the server validated the
  /// report, or the first incomplete step it reported.
  Future<CompletenessStep?> validateEngineer(String localId);

  /// Deletes the report on the server (not yet validated) and locally.
  Future<void> deleteRemote(String localId);
}

/// Result of [VisitesRepository.requestValidation].
sealed class ValidationOutcome {
  const ValidationOutcome();
}

/// The server validated the report.
final class ValidationDone extends ValidationOutcome {
  const ValidationDone();
}

/// Queued (offline / server unreachable): sent by the synchronization.
final class ValidationQueued extends ValidationOutcome {
  const ValidationQueued();
}

/// Refused: [step] is incomplete (local check or server answer).
final class ValidationIncomplete extends ValidationOutcome {
  const ValidationIncomplete(this.step);

  final CompletenessStep step;
}

/// User-facing failure of a visit operation.
class VisiteException implements Exception {
  const VisiteException(this.messageKey, {this.serverMessage});

  /// Localization key.
  final String messageKey;

  /// Message returned by the backend, shown as-is when present.
  final String? serverMessage;

  @override
  String toString() => serverMessage ?? messageKey;
}
