import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_environment.dart';
import 'injection.dart';

/// Riverpod bridge to the GetIt composition root: the only place where
/// providers read from [getIt]. Tests override these providers (or
/// re-register in GetIt) to replace dependencies.
final appEnvironmentProvider = Provider<AppEnvironment>(
  (ref) => getIt<AppEnvironment>(),
);

final dioProvider = Provider<Dio>((ref) => getIt<Dio>());
