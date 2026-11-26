import 'package:freezed_annotation/freezed_annotation.dart';

part 'affaire.freezed.dart';
part 'affaire.g.dart';

/// An affair (dossier) assigned to the engineer. Field set follows what the
/// preliminary-visit reference exposes; the Diagnostic & Expertise backend
/// contract may add or rename fields (mapping will live in data-layer DTOs).
@freezed
abstract class Affaire with _$Affaire {
  const factory Affaire({
    required String code,
    required String title,
    required String agency,
    required String region,
    required int year,
    required List<Site> sites,

    /// Maître d'ouvrage (client) and operation title, when the source
    /// provides them (RDEX `AffaireResource`).
    String? clientName,
    String? operationTitle,
  }) = _Affaire;

  const Affaire._();

  factory Affaire.fromJson(Map<String, dynamic> json) =>
      _$AffaireFromJson(json);

  bool get isMultiSite => sites.length > 1;
}

@freezed
abstract class Site with _$Site {
  const factory Site({
    required String code,
    required String affaireCode,
    required String address,
    double? latitude,
    double? longitude,
  }) = _Site;

  factory Site.fromJson(Map<String, dynamic> json) => _$SiteFromJson(json);
}
