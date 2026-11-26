import 'package:injectable/injectable.dart';

import '../../../../core/di/environments.dart';
import '../../domain/entities/fiche.dart';
import '../../domain/repositories/fiches_repository.dart';

/// Live mode: the generic Diagnostic & Expertise fiche has no backend and no
/// official form yet, so no fiche exists and none can be created. The RDEX
/// preliminary visit is handled by the `visites` feature.
@live
@LazySingleton(as: FichesRepository)
class UnavailableFichesRepository implements FichesRepository {
  @override
  Stream<List<Fiche>> watchAll() => Stream.value(const <Fiche>[]);

  @override
  Future<Fiche?> findById(String localId) async => null;

  @override
  Future<Fiche> createDraft({
    required String schemaId,
    required String authorName,
    FicheContext? context,
    EmergencyInfo? emergency,
  }) =>
      Future.error(UnsupportedError('fiche.unavailable_live'));

  @override
  Future<void> saveDraft(String localId, Map<String, Object?> values) =>
      Future.error(UnsupportedError('fiche.unavailable_live'));

  @override
  Future<void> validate(String localId) =>
      Future.error(UnsupportedError('fiche.unavailable_live'));
}
