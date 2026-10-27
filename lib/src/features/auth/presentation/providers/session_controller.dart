import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../../domain/entities/engineer.dart';
import '../../domain/repositories/auth_repository.dart';

/// Bridge to the GetIt composition root (implementation chosen by the
/// injectable environment).
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => getIt<AuthRepository>(),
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
