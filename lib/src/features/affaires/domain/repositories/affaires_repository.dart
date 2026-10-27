import '../entities/affaire.dart';

/// Affairs authorized for the signed-in engineer, read from local storage.
abstract interface class AffairesRepository {
  Future<List<Affaire>> fetchAll();

  Future<Affaire?> findByCode(String code);
}
