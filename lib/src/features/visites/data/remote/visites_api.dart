import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/di/environments.dart';
import '../../../../core/network/api_failure.dart';

/// HTTP calls of the RDEX preliminary visit API (`routes/api.php` 209-220
/// and 396, all behind `auth:sanctum`). Paths are relative to
/// `API_BASE_URL` (`…/api/`). Responses are returned raw; mapping lives in
/// `VisiteMapper`. Every call throws [ApiFailure] on error.
@live
@lazySingleton
class VisitesApi {
  VisitesApi(this._dio);

  final Dio _dio;

  /// Paginated list scoped by the user's privilege visibility
  /// (`getListeDesVisiteSansBesoinDeSelectionnerAffaire`). Sorted by `id`:
  /// the default `created_at` sort depends on a column the visit table may
  /// not have.
  Future<Map<String, dynamic>> dashboard({
    required int page,
    required int perPage,
    required String search,
    required String filterByEtat,
  }) =>
      _get('visites-dashboard', {
        'page': page,
        'per_page': perPage,
        'sort_by': 'id',
        'order': 'desc',
        'filter': search,
        'filter_by_etat': filterByEtat,
      });

  /// Visits of one affair/site (`index`) → `data.visites`, `data.avisCentral`.
  Future<Map<String, dynamic>> byAffaireSite(String affaire, String site) =>
      _get('visites-preliminaires', {'affaire': affaire, 'site': site});

  /// `data: {exists, avisCentrel, lastChangement}`.
  Future<Map<String, dynamic>> exists(String affaire, String site) =>
      _get('visite-preliminaire-exists', {'affaire': affaire, 'site': site});

  /// Prefill (not wrapped): `{demande, ouvrage, client, blocs, localisation}`.
  Future<Map<String, dynamic>> prefill(String affaire, String site) => _get(
        'visite-preliminaire/${Uri.encodeComponent(affaire)}/'
        '${Uri.encodeComponent(site)}',
      );

  Future<Map<String, dynamic>> edit(String encryptId) =>
      _get('visite-preliminaire/edit/${Uri.encodeComponent(encryptId)}');

  /// `data: {visiteId}` (plain id).
  Future<Map<String, dynamic>> store(FormData body) =>
      _post('visite-preliminaire/store', body);

  Future<Map<String, dynamic>> update(String encryptId, FormData body) => _post(
        'visite-preliminaire/update/${Uri.encodeComponent(encryptId)}',
        body,
      );

  Future<Map<String, dynamic>> delete(String encryptId) => guardApi(() async {
        final response = await _dio.delete<Map<String, dynamic>>(
          'visite-preliminaire/${Uri.encodeComponent(encryptId)}',
        );
        return response.data ?? const {};
      });

  /// `data: {check: true}` or `{step: 2..7, check: false}` (HTTP 200).
  Future<Map<String, dynamic>> validerIngenieur(String encryptId) => _post(
        'visite-preliminaire-validation/valider-ingenieur/'
        '${Uri.encodeComponent(encryptId)}',
        null,
      );

  Future<Map<String, dynamic>> _get(
    String path, [
    Map<String, Object?>? query,
  ]) =>
      guardApi(() async {
        final response = await _dio.get<Map<String, dynamic>>(
          path,
          queryParameters: query,
        );
        return response.data ?? const {};
      });

  Future<Map<String, dynamic>> _post(String path, Object? body) =>
      guardApi(() async {
        final response = await _dio.post<Map<String, dynamic>>(
          path,
          data: body,
        );
        return response.data ?? const {};
      });
}
