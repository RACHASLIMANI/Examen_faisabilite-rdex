import 'package:dio/dio.dart';
import 'package:visite_pre_rdex/src/core/config/app_environment.dart';
import 'package:visite_pre_rdex/src/core/config/flavor.dart';
import 'package:visite_pre_rdex/src/core/di/injection.dart';
import 'package:visite_pre_rdex/src/core/network/interceptors.dart';
import 'package:visite_pre_rdex/src/core/security/token_store.dart';
import 'package:visite_pre_rdex/src/features/affaires/domain/repositories/affaires_repository.dart';
import 'package:visite_pre_rdex/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:visite_pre_rdex/src/features/fiches/data/demo/demo_fiches_repository.dart';
import 'package:visite_pre_rdex/src/features/fiches/domain/repositories/fiches_repository.dart';
import 'package:visite_pre_rdex/src/features/affaires/data/live/live_affaires_repository.dart';
import 'package:visite_pre_rdex/src/features/auth/data/live/live_auth_repository.dart';
import 'package:visite_pre_rdex/src/features/fiches/data/live/unavailable_fiches_repository.dart';
import 'package:visite_pre_rdex/src/features/visites/data/demo/demo_visites_remote.dart';
import 'package:visite_pre_rdex/src/features/visites/data/local/visite_local_store.dart';
import 'package:visite_pre_rdex/src/features/visites/data/remote/live_visites_remote.dart';
import 'package:visite_pre_rdex/src/features/visites/data/visites_remote.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/repositories/visites_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const env = AppEnvironment(
    flavor: Flavor.dev,
    demoMode: true,
    connectTimeout: Duration(seconds: 3),
    networkLogs: true,
  );

  setUp(() async => getIt.reset());
  tearDown(() async => getIt.reset());

  test('demo graph resolves every registered dependency', () async {
    await configureDependencies(env);

    expect(getIt<AppEnvironment>(), env);
    expect(getIt<AuthRepository>(), isNotNull);
    expect(getIt<AffairesRepository>(), isNotNull);
    expect(getIt<TokenStore>(), isA<SecureTokenStore>());
    expect(
      identical(getIt<FichesRepository>(), getIt<DemoFichesRepository>()),
      isTrue,
      reason: 'the interface and the demo sync share one instance',
    );
  });

  test('lazy singletons are created once', () async {
    await configureDependencies(env);
    expect(identical(getIt<AuthRepository>(), getIt<AuthRepository>()), isTrue);
  });

  test('Dio is configured from the environment', () async {
    await configureDependencies(env);
    final dio = getIt<Dio>();
    expect(dio.options.baseUrl, isEmpty, reason: 'no API URL configured');
    expect(dio.options.connectTimeout, const Duration(seconds: 3));
    expect(
      dio.interceptors.whereType<RequireBaseUrlInterceptor>(),
      hasLength(1),
    );
    expect(dio.interceptors.whereType<AuthInterceptor>(), hasLength(1));
    expect(dio.interceptors.whereType<RedactingLogInterceptor>(), hasLength(1));
  });

  test('live mode resolves the RDEX implementations, never a demo one',
      () async {
    await configureDependencies(
      AppEnvironment(
        flavor: Flavor.dev,
        demoMode: false,
        apiBaseUrl: Uri.parse('http://rdex.example.test/api/'),
      ),
    );

    expect(getIt<AuthRepository>(), isA<LiveAuthRepository>());
    expect(getIt<AffairesRepository>(), isA<LiveAffairesRepository>());
    expect(getIt<FichesRepository>(), isA<UnavailableFichesRepository>());
    expect(getIt<VisitesRemote>(), isA<LiveVisitesRemote>());
    expect(getIt<VisiteLocalStore>(), isA<DriftVisiteLocalStore>());
    expect(getIt<VisitesRepository>(), isNotNull);
    expect(getIt.isRegistered<DemoFichesRepository>(), isFalse);
    expect(getIt<Dio>().options.baseUrl, 'http://rdex.example.test/api/');
  });

  test('demo mode simulates the server and keeps the database in memory',
      () async {
    await configureDependencies(env);
    expect(getIt<VisitesRemote>(), isA<DemoVisitesRemote>());
    expect(getIt<VisiteLocalStore>(), isA<DriftVisiteLocalStore>());
  });

  test('a dependency can be replaced for tests', () async {
    await configureDependencies(env);
    final fake = _FakeTokenStore();
    getIt
      ..unregister<TokenStore>()
      ..registerSingleton<TokenStore>(fake);
    expect(getIt<TokenStore>(), same(fake));
  });
}

class _FakeTokenStore implements TokenStore {
  @override
  Future<void> clear() async {}

  @override
  Future<String?> readAccessToken() async => null;

  @override
  Future<void> writeAccessToken(String token) async {}
}
