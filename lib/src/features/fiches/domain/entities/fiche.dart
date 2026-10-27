import 'package:freezed_annotation/freezed_annotation.dart';

part 'fiche.freezed.dart';
part 'fiche.g.dart';

/// Workflow status of a fiche. The final list depends on the official
/// validation workflow (not specified yet).
enum FicheStatus { draft, validated }

/// Synchronization state, independent from [FicheStatus]. A fiche is only
/// [synced] after the server acknowledged it.
enum FicheSyncState { localOnly, pending, uploading, synced, failed }

/// Normal fiches are attached to an affair and a site.
@freezed
abstract class FicheContext with _$FicheContext {
  const factory FicheContext({
    required String affaireCode,
    required String affaireTitle,
    required String siteCode,
    required String siteAddress,
  }) = _FicheContext;

  factory FicheContext.fromJson(Map<String, dynamic> json) =>
      _$FicheContextFromJson(json);
}

/// Emergency fiches are created when the normal construction reference is
/// unavailable; they are linked to an affair later (rules to be specified).
@freezed
abstract class EmergencyInfo with _$EmergencyInfo {
  const factory EmergencyInfo({
    required String locationDescription,
    required String reason,
    double? latitude,
    double? longitude,
  }) = _EmergencyInfo;

  factory EmergencyInfo.fromJson(Map<String, dynamic> json) =>
      _$EmergencyInfoFromJson(json);
}

@freezed
abstract class FichePhoto with _$FichePhoto {
  const factory FichePhoto({
    required String id,
    required DateTime createdAt,
    @Default('') String caption,
  }) = _FichePhoto;

  factory FichePhoto.fromJson(Map<String, dynamic> json) =>
      _$FichePhotoFromJson(json);
}

/// A point of a signature stroke, normalized to 0..1 in both axes.
@freezed
abstract class SignaturePoint with _$SignaturePoint {
  const factory SignaturePoint(double x, double y) = _SignaturePoint;

  factory SignaturePoint.fromJson(Map<String, dynamic> json) =>
      _$SignaturePointFromJson(json);
}

/// Handwritten signature as normalized strokes.
@freezed
abstract class SignatureData with _$SignatureData {
  const factory SignatureData({
    required List<List<SignaturePoint>> strokes,
    required String signerName,
    required DateTime signedAt,
  }) = _SignatureData;

  factory SignatureData.fromJson(Map<String, dynamic> json) =>
      _$SignatureDataFromJson(json);
}

/// A diagnostic fiche. Not JSON-serializable yet: form answers hold typed
/// values (dates, photos, signature) whose storage format will be defined
/// with the Drift schema.
@freezed
abstract class Fiche with _$Fiche {
  const factory Fiche({
    /// Client-generated identifier, stable from creation (also the future
    /// idempotency key).
    required String localId,

    /// Human-readable local reference shown to the engineer.
    required String reference,
    required String schemaId,
    required FicheStatus status,
    required FicheSyncState syncState,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String authorName,
    FicheContext? context,
    EmergencyInfo? emergency,
    String? serverId,

    /// Localization key of the last synchronization error.
    String? syncError,

    /// Form answers keyed by field key (photos and signature included).
    @Default(<String, Object?>{}) Map<String, Object?> values,
  }) = _Fiche;

  const Fiche._();

  bool get isEmergency => emergency != null;
  bool get isEditable => status == FicheStatus.draft;
}
