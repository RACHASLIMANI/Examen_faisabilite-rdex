import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../../features/fiches/data/demo/demo_fiches_repository.dart';
import '../../features/fiches/domain/repositories/fiches_repository.dart';
import '../config/app_environment.dart';
import '../network/dio_factory.dart';
import '../security/token_store.dart';
import 'environments.dart';
import 'injection.config.dart';

/// Composition root. Only bootstrap code and the Riverpod bridge providers
/// (`core/di/core_providers.dart`) may call [getIt]; widgets, notifiers and
/// repositories receive their dependencies through constructors/providers.
final GetIt getIt = GetIt.instance;

@InjectableInit(ignoreUnregisteredTypes: [AppEnvironment])
Future<void> configureDependencies(AppEnvironment env) async {
  if (!env.demoMode) {
    // Fail fast instead of silently running on demo data in a live build.
    throw StateError(
      'Live repositories are not implemented yet (no backend contract). '
      'Set DEMO_MODE=true.',
    );
  }
  getIt.registerSingleton<AppEnvironment>(env);
  getIt.init(environment: demoEnv);
}

@module
abstract class CoreModule {
  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @lazySingleton
  Dio dio(AppEnvironment env, TokenStore tokens) => createDio(env, tokens);

  /// The demo fiches repository is also used directly by the demo sync, so
  /// the interface resolves to the same instance.
  @demo
  @lazySingleton
  FichesRepository fichesRepository(DemoFichesRepository repository) =>
      repository;
}
