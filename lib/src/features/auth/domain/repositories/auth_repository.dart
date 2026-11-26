import '../entities/engineer.dart';

/// Authentication contract. The real backend contract (endpoints, token
/// format, refresh, offline policy) has not been provided yet.
abstract interface class AuthRepository {
  /// Returns the engineer of a still-valid local session, or null.
  Future<Engineer?> restoreSession();

  /// Throws an [AuthException] when credentials are rejected.
  Future<Engineer> signIn(
      {required String matricule, required String password});

  /// "Se connecter hors ligne": no network call. Succeeds only for an
  /// engineer who already signed in online on this device, with the same
  /// password (checked against the local verifier). Throws [AuthException]
  /// (`auth.error_offline_unknown` / `auth.error_invalid`).
  Future<Engineer> signInOffline({
    required String matricule,
    required String password,
  });

  Future<void> signOut();
}

class AuthException implements Exception {
  const AuthException(this.messageKey);

  /// Localization key of the user-facing message.
  final String messageKey;

  @override
  String toString() => messageKey;
}
