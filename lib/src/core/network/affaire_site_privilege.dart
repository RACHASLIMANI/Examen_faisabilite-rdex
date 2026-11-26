import 'package:dio/dio.dart';

import 'api_failure.dart';
import 'json_map.dart';

/// Scope returned by `GET /api/privilege/affaire_site` for listing affairs.
class AffaireSiteScope {
  const AffaireSiteScope({
    this.visibilite,
    this.direction,
    this.structureCode,
  });

  /// `N`, `R`, `L`, `P` — drives whether a structure filter is required.
  final String? visibilite;

  /// Selected directorate (`selected_dr`), when the backend sets one.
  final String? direction;

  /// CDE / agency code (`selected_str.code` or the user's structure).
  final String? structureCode;
}

/// `GET /api/privilege/affaire_site` (`PrivilegeController`): privileges,
/// directions and structures for the signed-in user. The backend uses this
/// call to establish the affaire/site visibility scope before listing affairs
/// (`GET /api/affaires`).
Future<AffaireSiteScope> loadAffaireSiteScope(Dio dio) async {
  return guardApi(() async {
    final response =
        await dio.get<Map<String, dynamic>>('privilege/affaire_site');
    final data = asJsonMap(asJsonMap(response.data)['data']);
    if (data.isEmpty) {
      throw const ApiUnexpected('Invalid affaire_site privilege payload');
    }
    final privileges = asJsonMap(data['privileges']);
    if (privileges['authorized'] == false) {
      throw const ApiForbidden();
    }
    if (privileges['consultation'] == false) {
      throw const ApiForbidden();
    }

    final selectedDr = _text(data['selected_dr']);
    final selectedStr = data['selected_str'];
    String? structureCode;
    if (selectedStr is Map) {
      structureCode = _text(asJsonMap(selectedStr)['code']);
    }

    return AffaireSiteScope(
      visibilite: _text(privileges['visibilite']),
      direction: selectedDr,
      structureCode: structureCode,
    );
  });
}

/// Backward-compatible alias used after login.
Future<void> ensureAffaireSitePrivilege(Dio dio) async {
  await loadAffaireSiteScope(dio);
}

String? _text(Object? value) {
  if (value == null) return null;
  final text = '$value'.trim();
  return text.isEmpty ? null : text;
}
