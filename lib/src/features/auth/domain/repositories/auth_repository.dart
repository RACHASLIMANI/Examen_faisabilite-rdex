import '../entities/engineer.dart';

/// Authentication contract. The real backend contract (endpoints, token
/// format, refresh, offline policy) has not been provided yet.
abstract interface class AuthRepository {
  /// Returns the engineer of a still-valid local session, or null.
  Future<Engineer?> restoreSession();

  /// Throws an [AuthException] when credentials are rejected.
  Future<Engineer> signIn(
      {required String matricule, required String password});

  Future<void> signOut();
}

class AuthException implements Exception {
  const AuthException(this.messageKey);

  /// Localization key of the user-facing message.
  final String messageKey;

  @override
  String toString() => messageKey;
}
