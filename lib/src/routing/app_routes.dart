/// Centralized route paths for GoRouter. Use these instead of raw strings.
abstract final class AppRoutes {
  AppRoutes._();

  static const String login = '/login';

  static const String dashboard = '/dashboard';
  static const String affaires = '/affaires';
  static const String fiches = '/fiches';
  static const String sync = '/sync';
  static const String profile = '/profile';

  static String affaire(String code) =>
      '$affaires/${Uri.encodeComponent(code)}';
  static String fiche(String localId) => '$fiches/$localId';
  static String ficheEdit(String localId) => '$fiches/$localId/edit';
  static const String emergencyFiche = '/fiches-urgence/new';

  /// RDEX preliminary visits (root navigator; the list is also the
  /// "Fiches" tab in live mode).
  static const String visites = '/visites';
  static const String visiteNew = '/visites/new';
  static String visite(String localId) => '$visites/$localId';
  static String visiteEdit(String localId) => '$visites/$localId/edit';
  static String visitePdf(String localId) => '$visites/$localId/pdf';

  /// Debug-only component gallery.
  static const String uiShowcase = '/debug/ui-showcase';
}
