import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_environment.dart';
import '../security/session_events.dart';
import '../security/session_scope.dart';
import 'injection.dart';

/// Riverpod bridge to the GetIt composition root: the only place where
/// providers read from [getIt]. Tests override these providers (or
/// re-register in GetIt) to replace dependencies.
final appEnvironmentProvider = Provider<AppEnvironment>(
  (ref) => getIt<AppEnvironment>(),
);

final dioProvider = Provider<Dio>((ref) => getIt<Dio>());

final sessionEventsProvider = Provider<SessionEvents>(
  (ref) => getIt<SessionEvents>(),
);

final sessionScopeProvider = Provider<SessionScope>(
  (ref) => getIt<SessionScope>(),
);
