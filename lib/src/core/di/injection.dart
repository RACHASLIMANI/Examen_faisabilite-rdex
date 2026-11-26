import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../../features/fiches/data/demo/demo_fiches_repository.dart';
import '../../features/fiches/domain/repositories/fiches_repository.dart';
import '../config/app_environment.dart';
import '../network/dio_factory.dart';
import '../security/session_events.dart';
import '../security/token_store.dart';
import 'environments.dart';
import 'injection.config.dart';

/// Composition root. Only bootstrap code and the Riverpod bridge providers
/// (`core/di/core_providers.dart`) may call [getIt]; widgets, notifiers and
/// repositories receive their dependencies through constructors/providers.
final GetIt getIt = GetIt.instance;

/// `DEMO_MODE=true` → in-memory demo repositories; `false` → repositories
/// backed by the RDEX API (`API_BASE_URL`, validated by [AppEnvironment]).
@InjectableInit(ignoreUnregisteredTypes: [AppEnvironment])
Future<void> configureDependencies(AppEnvironment env) async {
  getIt.registerSingleton<AppEnvironment>(env);
  getIt.init(environment: env.demoMode ? demoEnv : liveEnv);
}

@module
abstract class CoreModule {
  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @lazySingleton
  Dio dio(AppEnvironment env, TokenStore tokens, SessionEvents events) =>
      createDio(env, tokens, events);

  /// The demo fiches repository is also used directly by the demo sync, so
  /// the interface resolves to the same instance.
  @demo
  @lazySingleton
  FichesRepository fichesRepository(DemoFichesRepository repository) =>
      repository;
}
