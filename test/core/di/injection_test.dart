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

  test('live mode fails fast while live repositories do not exist', () {
    expect(
      () => configureDependencies(
        AppEnvironment(
          flavor: Flavor.dev,
          demoMode: false,
          apiBaseUrl: Uri.parse('https://api.example.test'),
        ),
      ),
      throwsStateError,
    );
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
