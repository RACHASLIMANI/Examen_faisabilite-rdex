import '../entities/fiche.dart';

/// Local-first fiche storage. Every method works offline.
abstract interface class FichesRepository {
  Stream<List<Fiche>> watchAll();

  Future<Fiche?> findById(String localId);

  Future<Fiche> createDraft({
    required String schemaId,
    required String authorName,
    FicheContext? context,
    EmergencyInfo? emergency,
  });

  /// Persists draft answers. Never changes the sync state of a validated fiche.
  Future<void> saveDraft(String localId, Map<String, Object?> values);

  /// Locks the fiche and queues it for synchronization.
  Future<void> validate(String localId);
}
