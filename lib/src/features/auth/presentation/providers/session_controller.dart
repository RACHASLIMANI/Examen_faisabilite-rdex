import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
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
  Future<Engineer?> build() {
    final subscription = ref
        .read(sessionEventsProvider)
        .onUnauthorized
        .listen((_) => unawaited(expire()));
    ref.onDispose(subscription.cancel);
    // Data sources read the current engineer and mode from SessionScope.
    listenSelf((_, next) {
      final engineer = next.value;
      ref.read(sessionScopeProvider).update(
            matricule: engineer?.matricule,
            structureCode: engineer?.structureCode,
            offline: engineer?.offline ?? false,
          );
    });
    return ref.read(authRepositoryProvider).restoreSession();
  }

  /// [offline]: "Se connecter hors ligne" (local verifier, no network).
  Future<void> signIn({
    required String matricule,
    required String password,
    bool offline = false,
  }) async {
    ref.read(sessionExpiredProvider.notifier).value = false;
    state = const AsyncLoading<Engineer?>();
    final repo = ref.read(authRepositoryProvider);
    state = await AsyncValue.guard(
      () => offline
          ? repo.signInOffline(matricule: matricule, password: password)
          : repo.signIn(matricule: matricule, password: password),
    );
  }

  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut();
    state = const AsyncData(null);
  }

  bool _expiring = false;

  /// The server rejected the token (HTTP 401): the session ends, local
  /// drafts are kept, and the login screen explains why. Runs once even
  /// when several requests fail together (the logout call itself answers
  /// 401 with a revoked token).
  Future<void> expire() async {
    if (_expiring || state.value == null) return;
    _expiring = true;
    try {
      ref.read(sessionExpiredProvider.notifier).value = true;
      state = const AsyncData(null);
      await ref.read(authRepositoryProvider).signOut();
    } finally {
      _expiring = false;
    }
  }
}

final sessionProvider = AsyncNotifierProvider<SessionController, Engineer?>(
  SessionController.new,
);

/// Matricule of the signed-in engineer. User-scoped providers watch it so
/// their cache is dropped when the user changes (no cross-user data).
final currentMatriculeProvider = Provider<String?>(
  (ref) => ref.watch(sessionProvider.select((s) => s.value?.matricule)),
);

class SessionExpiredController extends Notifier<bool> {
  @override
  bool build() => false;

  // ignore: avoid_setters_without_getters
  set value(bool expired) => state = expired;
}

/// True after a 401 ended the session (shown once on the login screen).
final sessionExpiredProvider = NotifierProvider<SessionExpiredController, bool>(
  SessionExpiredController.new,
);
