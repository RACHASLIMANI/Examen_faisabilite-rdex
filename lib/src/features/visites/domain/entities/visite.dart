import 'package:freezed_annotation/freezed_annotation.dart';

part 'visite.freezed.dart';
part 'visite.g.dart';

/// Validation state of a preliminary visit, as derived by the RDEX backend
/// (`helpers.php` `filterLesEntitesSelonLeTypeDeValidite`):
/// - [brouillon]: not validated by the engineer (`validation_ingénieur=0`);
/// - [aValider]: validated by the engineer, awaiting the CDE director;
/// - [approuvee] / [rejetee]: director decision `Validée` / `Rejetée`.
enum VisiteStatus { brouillon, aValider, approuvee, rejetee }

/// Local synchronization state. A visit is [synced] only after the server
/// acknowledged the last sent version (HTTP 2xx).
enum VisiteSyncState { localOnly, pending, uploading, synced, failed }

/// Affair/site the visit belongs to, plus the read-only identification data
/// printed on the report (affair, client, BRD ouvrage, structure).
@freezed
abstract class VisiteContext with _$VisiteContext {
  const factory VisiteContext({
    required String affaireCode,
    required String siteCode,
    String? affaireTitle,
    String? operationTitle,
    String? clientName,
    String? structureName,
    String? chargeAffaire,

    /// `RDEX_ouvrages.id` printed as "Réf. BRD" by the backend template.
    String? refBrd,
    String? siteAddress,
  }) = _VisiteContext;

  factory VisiteContext.fromJson(Map<String, dynamic> json) =>
      _$VisiteContextFromJson(json);
}

/// Identification block (`formulaire[...]` keys of the store/update API).
/// Numbers are kept as typed text and normalized when sent.
@freezed
abstract class VisiteHeader with _$VisiteHeader {
  const factory VisiteHeader({
    DateTime? dateDebut,
    DateTime? dateFin,

    /// "HH:MM" (`dureeVisite`).
    String? dureeVisite,
    String? latitude,
    String? longitude,

    /// Distance site – CDE in km (`distance`, accepted by update only).
    String? distance,

    /// `coordinatesRecontrees` (contraintes rencontrées), filled only when
    /// [contraintesRencontreesOuiNon] is `'1'`.
    @Default('') String contraintesRencontrees,

    /// `'1'` / `'0'` — local UX; not a separate backend field.
    String? contraintesRencontreesOuiNon,
    @Default('') String refLettreCommande,
    @Default('') String autreRecueilInformations,
    @Default('') String autreObservation,
    @Default('') String autrePerspectif,
    @Default('') String commentaire1,
    @Default('') String commentaire2,
  }) = _VisiteHeader;

  factory VisiteHeader.fromJson(Map<String, dynamic> json) =>
      _$VisiteHeaderFromJson(json);
}

/// One attendee (`presences[i]`).
@freezed
abstract class VisitePresence with _$VisitePresence {
  const factory VisitePresence({
    @Default('') String nomPrenom,
    @Default('') String organisme,
    @Default('') String fonction,
    @Default('') String coordonnees,
    @Default('') String email,
    @Default('') String tel,
  }) = _VisitePresence;

  factory VisitePresence.fromJson(Map<String, dynamic> json) =>
      _$VisitePresenceFromJson(json);
}

/// Values compared by the backend surface computation.
abstract final class BlocTypes {
  static const batiment = 'Bâtiment';
  static const autreOuvrage = 'Autre ouvrage';

  static const lineaire = 'En Linéaire';
  static const hauteurUniforme = 'En Hauteur Uniforme';
  static const hauteurVariable = 'En Hauteur Variable';
  static const reseau = 'En Réseau';

  static const autresOuvrages = [
    lineaire,
    hauteurUniforme,
    hauteurVariable,
    reseau,
  ];
}

/// One row of the annex "Détail de calcul de la surface totale construite"
/// (`blocs[i]`).
@freezed
abstract class VisiteBloc with _$VisiteBloc {
  const factory VisiteBloc({
    @Default('') String designation,
    @Default('') String typologie,

    /// Emprise (m²) or linear length (ml) depending on the type.
    @Default('') String emprise,

    /// Number of levels (buildings) or height in ml (`niveauBloc`).
    @Default('') String niveauBloc,
    @Default('') String nombreBloc,

    /// Empty on a row just added in the form (type not chosen yet).
    @Default(BlocTypes.batiment) String typeBloc,
    String? typeAutreOuvrage,
  }) = _VisiteBloc;

  factory VisiteBloc.fromJson(Map<String, dynamic> json) =>
      _$VisiteBlocFromJson(json);
}

/// One checklist row (`checkList[i]`), matched to its question by position.
@freezed
abstract class ChecklistAnswer with _$ChecklistAnswer {
  const factory ChecklistAnswer({
    /// '1' = OUI / checked, '0' = NON / unchecked, null = not answered.
    String? appreciation,
    String? recueilInformations,
    String? recommendations,
    String? observations,
    String? elementConcerne,
    String? refLocalisation,
  }) = _ChecklistAnswer;

  factory ChecklistAnswer.fromJson(Map<String, dynamic> json) =>
      _$ChecklistAnswerFromJson(json);
}

/// One of the two report photos (`formulaire[photo_1|photo_2]`).
@freezed
abstract class VisitePhoto with _$VisitePhoto {
  const factory VisitePhoto({
    /// File kept in the app documents directory (taken on this device).
    String? localPath,

    /// `previewUrl` / `previewUrl1` of an already uploaded photo.
    String? remoteUrl,

    /// True when the server copy must be replaced or removed at next send.
    @Default(false) bool changed,
  }) = _VisitePhoto;

  const VisitePhoto._();

  factory VisitePhoto.fromJson(Map<String, dynamic> json) =>
      _$VisitePhotoFromJson(json);

  bool get isEmpty => localPath == null && remoteUrl == null;
}

/// A preliminary visit report ("Compte rendu de la visite d'examen de la
/// faisabilité de la mission DEX"), edited locally and sent to the server.
@freezed
abstract class VisiteDraft with _$VisiteDraft {
  const factory VisiteDraft({
    /// Local identifier, stable across sends.
    required String localId,
    required VisiteContext context,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(1) int numeroVisite,
    @Default(VisiteHeader()) VisiteHeader header,
    @Default(<VisitePresence>[]) List<VisitePresence> presences,
    @Default(<VisiteBloc>[]) List<VisiteBloc> blocs,

    /// Always 21 rows (see `ChecklistCatalog`).
    @Default(<ChecklistAnswer>[]) List<ChecklistAnswer> checklist,
    @Default(VisitePhoto()) VisitePhoto photo1,
    @Default(VisitePhoto()) VisitePhoto photo2,

    /// Plain server id (`RDEX_visites.id`) once created.
    int? serverId,

    /// Laravel-encrypted id required by edit/update/delete/validate routes.
    String? encryptId,
    @Default(VisiteStatus.brouillon) VisiteStatus status,
    @Default(VisiteSyncState.localOnly) VisiteSyncState syncState,

    /// Server or network message of the last failed send.
    String? syncError,
    DateTime? lastSyncedAt,
    String? dateValidationIngenieur,
    String? validationIngenieurName,
    String? dateReponseDirecteur,
    String? validationDirecteurName,
    String? commentairesDirecteur,

    /// Director checklist (5 rows, read-only on mobile).
    @Default(<ChecklistAnswer>[]) List<ChecklistAnswer> checklistDirecteur,

    /// `TR` / `TNR` / `TINST` … of the affair (read-only).
    String? recevabiliteCode,

    /// Server ids of the affair/site recorded just BEFORE `store` was
    /// called. Persisted so a retry after a lost response adopts the record
    /// the first attempt created instead of creating a duplicate (the
    /// backend has no idempotency key). Null when no creation is pending.
    List<int>? createKnownIds,

    /// Whether the pending creation is a new version (central opinion
    /// `Défavorable`) rather than the first visit.
    @Default(false) bool createAsNewVersion,

    /// Local number `VP-AAAA-NNNN`, unique per engineer and year.
    String? numeroLocal,

    /// Temporary affair reference `URG-AAAA-NNN` of an emergency report
    /// (created without an existing affair). Kept after linking.
    String? urgenceRef,

    /// Validation requested while offline, sent by the synchronization.
    @Default(false) bool validationPending,
  }) = _VisiteDraft;

  const VisiteDraft._();

  factory VisiteDraft.fromJson(Map<String, dynamic> json) =>
      _$VisiteDraftFromJson(json);

  /// The backend keeps editing open after validation, but the mobile app
  /// only edits visits not yet submitted to the director (or rejected).
  bool get isEditable =>
      status == VisiteStatus.brouillon || status == VisiteStatus.rejetee;

  /// Everything but `synced`: an interrupted upload (`uploading`) is unsent.
  bool get hasUnsentChanges => syncState != VisiteSyncState.synced;

  /// Shown on the Synchronization page and sent by [SyncEngine]: only the
  /// reports the engineer validated ([validationPending]). Drafts, and
  /// rejected reports being corrected, stay on the device until they are
  /// validated (user decision 2026-11-12).
  bool get isAwaitingSynchronization => !needsAffaireLink && validationPending;

  /// Emergency report not yet linked to a real affair: the backend cannot
  /// create a report without an existing affair/site, so it cannot be sent.
  bool get needsAffaireLink =>
      urgenceRef != null && context.affaireCode == urgenceRef;

  /// Validated by the engineer (server state "Validée"), possibly approved.
  bool get isValidated =>
      status == VisiteStatus.aValider || status == VisiteStatus.approuvee;
}

/// A row of the server list (`VisitePreliminaireResource`).
@freezed
abstract class VisiteSummary with _$VisiteSummary {
  const factory VisiteSummary({
    required int id,
    required String encryptId,
    required String affaireCode,
    required String siteCode,
    required VisiteStatus status,
    @Default(1) int numeroVisite,
    String? affaireTitle,
    String? clientName,
    String? structureName,
    String? dateCreation,
    String? dateDebut,
    String? dateFin,
    String? recevabilite,
  }) = _VisiteSummary;
}

/// Page of the `visites-dashboard` list.
@freezed
abstract class VisitePage with _$VisitePage {
  const factory VisitePage({
    required List<VisiteSummary> items,
    required int page,
    required int lastPage,
    required int total,
  }) = _VisitePage;
}

/// Answer of `visite-preliminaire-exists`.
@freezed
abstract class VisiteExistence with _$VisiteExistence {
  const factory VisiteExistence({
    required bool exists,
    String? avisCentral,
    @Default('ATT') String lastChangement,
  }) = _VisiteExistence;
}

/// Server data used to prefill a new visit (`visite-preliminaire/{a}/{s}`).
@freezed
abstract class VisitePrefill with _$VisitePrefill {
  const factory VisitePrefill({
    @Default(<VisiteBloc>[]) List<VisiteBloc> blocs,
    String? clientName,
    String? operationTitle,
    String? refBrd,
    String? distance,
    String? localisation,
    String? latitude,
    String? longitude,
  }) = _VisitePrefill;
}
