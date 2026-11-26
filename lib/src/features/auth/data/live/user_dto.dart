import '../../domain/entities/engineer.dart';

/// Maps `App\Http\Resources\UserResource` (GET /api/user → `data`).
///
/// Keys: nom, prenom, matricule, email, role, nomPrenom, agence, direction,
/// structure{nom, code}, nom_agence, profile{code, libelle}|'', fonction.
abstract final class UserDto {
  static Engineer toEngineer(Map<String, dynamic> json) {
    final structure = json['structure'];
    final fullName = _text(json['nomPrenom']) ??
        [_text(json['nom']), _text(json['prenom'])]
            .whereType<String>()
            .join(' ');
    return Engineer(
      matricule: _text(json['matricule']) ?? '',
      fullName: fullName.trim(),
      structure: (structure is Map ? _text(structure['nom']) : null) ??
          _text(json['nom_agence']) ??
          '',
      structureCode: structure is Map
          ? _text(structure['code'])
          : _text(json['code_agence']),
      role: _role(json),
      direction: _text(json['direction']),
    );
  }

  /// `role` is the first role's label; the backend expression may also yield
  /// an object or a list. Falls back on the RDEX profile, then the function.
  static String _role(Map<String, dynamic> json) {
    final role = json['role'];
    final fromRole = switch (role) {
      final String s => _text(s),
      final Map<dynamic, dynamic> m => _text(m['libelle']),
      final List<dynamic> l when l.isNotEmpty && l.first is Map =>
        _text((l.first as Map)['libelle']),
      _ => null,
    };
    final profile = json['profile'];
    return fromRole ??
        (profile is Map ? _text(profile['libelle']) : null) ??
        _text(json['fonction']) ??
        '';
  }

  static String? _text(Object? value) {
    if (value == null) return null;
    final text = '$value'.trim();
    return text.isEmpty ? null : text;
  }
}
