import 'package:injectable/injectable.dart';

import '../../../../core/demo/demo.dart';
import '../../../../core/di/environments.dart';
import '../../domain/entities/engineer.dart';
import '../../domain/repositories/auth_repository.dart';

/// DEMO ONLY — accepts any non-empty credentials, keeps nothing on disk and
/// never stores the password. Replaced by the real implementation once the
/// authentication contract is known.
@demo
@LazySingleton(as: AuthRepository)
class DemoAuthRepository implements AuthRepository {
  @override
  Future<Engineer?> restoreSession() async => null;

  @override
  Future<Engineer> signIn({
    required String matricule,
    required String password,
  }) async {
    await demoLatency(700);
    if (matricule.trim().isEmpty || password.isEmpty) {
      throw const AuthException('auth.error_invalid');
    }
    return Engineer(
      matricule: matricule.trim().toUpperCase(),
      fullName: 'Ingénieur Démo',
      structure: 'Agence démo',
      role: 'Ingénieur',
      direction: 'Direction régionale (démo)',
    );
  }

  @override
  Future<Engineer> signInOffline({
    required String matricule,
    required String password,
  }) async =>
      (await signIn(matricule: matricule, password: password))
          .copyWith(offline: true);

  @override
  Future<void> signOut() => demoLatency(200);
}
