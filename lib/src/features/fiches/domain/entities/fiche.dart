/// Workflow status of a fiche. The final list depends on the official
/// validation workflow (not specified yet).
enum FicheStatus { draft, validated }

/// Synchronization state, independent from [FicheStatus]. A fiche is only
/// [synced] after the server acknowledged it.
enum FicheSyncState { localOnly, pending, uploading, synced, failed }

/// Normal fiches are attached to an affair and a site.
class FicheContext {
  const FicheContext({
    required this.affaireCode,
    required this.affaireTitle,
    required this.siteCode,
    required this.siteAddress,
  });

  final String affaireCode;
  final String affaireTitle;
  final String siteCode;
  final String siteAddress;
}

/// Emergency fiches are created when the normal construction reference is
/// unavailable; they are linked to an affair later (rules to be specified).
class EmergencyInfo {
  const EmergencyInfo({
    required this.locationDescription,
    required this.reason,
    this.latitude,
    this.longitude,
  });

  final String locationDescription;
  final String reason;
  final double? latitude;
  final double? longitude;
}

class FichePhoto {
  const FichePhoto({
    required this.id,
    required this.createdAt,
    this.caption = '',
  });

  final String id;
  final DateTime createdAt;
  final String caption;
}

/// Handwritten signature as normalized strokes (0..1 coordinates).
class SignatureData {
  const SignatureData({
    required this.strokes,
    required this.signerName,
    required this.signedAt,
  });

  final List<List<(double, double)>> strokes;
  final String signerName;
  final DateTime signedAt;
}

class Fiche {
  const Fiche({
    required this.localId,
    required this.reference,
    required this.schemaId,
    required this.status,
    required this.syncState,
    required this.createdAt,
    required this.updatedAt,
    required this.authorName,
    this.context,
    this.emergency,
    this.serverId,
    this.syncError,
    this.values = const {},
  });

  /// Client-generated identifier, stable from creation (also the future
  /// idempotency key).
  final String localId;

  /// Human-readable local reference shown to the engineer.
  final String reference;
  final String schemaId;
  final FicheContext? context;
  final EmergencyInfo? emergency;
  final FicheStatus status;
  final FicheSyncState syncState;
  final String? serverId;
  final String? syncError;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String authorName;

  /// Form answers keyed by field key (photos and signature included).
  final Map<String, Object?> values;

  bool get isEmergency => emergency != null;
  bool get isEditable => status == FicheStatus.draft;

  Fiche copyWith({
    FicheContext? context,
    FicheStatus? status,
    FicheSyncState? syncState,
    String? serverId,
    String? syncError,
    bool clearSyncError = false,
    DateTime? updatedAt,
    Map<String, Object?>? values,
  }) {
    return Fiche(
      localId: localId,
      reference: reference,
      schemaId: schemaId,
      context: context ?? this.context,
      emergency: emergency,
      status: status ?? this.status,
      syncState: syncState ?? this.syncState,
      serverId: serverId ?? this.serverId,
      syncError: clearSyncError ? null : (syncError ?? this.syncError),
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      authorName: authorName,
      values: values ?? this.values,
    );
  }
}
