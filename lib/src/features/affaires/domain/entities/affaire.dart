/// An affair (dossier) assigned to the engineer. Field set follows what the
/// preliminary-visit reference exposes; the Diagnostic & Expertise backend
/// contract may add or rename fields.
class Affaire {
  const Affaire({
    required this.code,
    required this.title,
    required this.agency,
    required this.region,
    required this.year,
    required this.sites,
  });

  final String code;
  final String title;
  final String agency;
  final String region;
  final int year;
  final List<Site> sites;

  bool get isMultiSite => sites.length > 1;
}

class Site {
  const Site({
    required this.code,
    required this.affaireCode,
    required this.address,
    this.latitude,
    this.longitude,
  });

  final String code;
  final String affaireCode;
  final String address;
  final double? latitude;
  final double? longitude;
}
