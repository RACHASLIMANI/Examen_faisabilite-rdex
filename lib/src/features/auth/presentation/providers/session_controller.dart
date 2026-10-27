import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/demo/demo_auth_repository.dart';
import '../../domain/entities/engineer.dart';
import '../../domain/repositories/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => DemoAuthRepository(),
);

/// Current session: `null` data means signed out.
class SessionController extends AsyncNotifier<Engineer?> {
  @override
  Future<Engineer?> build() =>
      ref.read(authRepositoryProvider).restoreSession();

  Future<void> signIn({
    required String matricule,
    required String password,
  }) async {
    state = const AsyncLoading<Engineer?>();
    state = await AsyncValue.guard(
      () => ref
          .read(authRepositoryProvider)
          .signIn(matricule: matricule, password: password),
    );
  }

  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut();
    state = const AsyncData(null);
  }
}

final sessionProvider = AsyncNotifierProvider<SessionController, Engineer?>(
  SessionController.new,
);
