import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:visite_pre_rdex/src/core/config/app_environment.dart';
import 'package:visite_pre_rdex/src/core/config/flavor.dart';
import 'package:visite_pre_rdex/src/core/network/api_failure.dart';
import 'package:visite_pre_rdex/src/core/network/dio_factory.dart';
import 'package:visite_pre_rdex/src/core/network/interceptors.dart';
import 'package:visite_pre_rdex/src/core/security/token_store.dart';
import 'package:flutter_test/flutter_test.dart';

/// Scripted HTTP adapter: records requests, answers with a fixed status or
/// throws a connection error. No real network.
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter({this.status = 200, this.fail = false});

  final int status;
  final bool fail;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    if (fail) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline',
      );
    }
    return ResponseBody.fromString(
      jsonEncode({'ok': status < 400}),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _Tokens implements TokenStore {
  _Tokens(this.token);

  final String? token;

  @override
  Future<void> clear() async {}

  @override
  Future<String?> readAccessToken() async => token;

  @override
  Future<void> writeAccessToken(String token) async {}
}

class _ThrowingTokens implements TokenStore {
  @override
  Future<void> clear() async {}

  @override
  Future<String?> readAccessToken() async =>
      throw StateError('keystore unavailable');

  @override
  Future<void> writeAccessToken(String token) async {}
}

void main() {
  final env = AppEnvironment(
    flavor: Flavor.dev,
    demoMode: false,
    apiBaseUrl: Uri.parse('https://api.example.test'),
  );

  Dio dioWith(_FakeAdapter adapter, {String? token}) =>
      createDio(env, _Tokens(token))..httpClientAdapter = adapter;

  test('adds the bearer token when one is stored', () async {
    final adapter = _FakeAdapter();
    await dioWith(adapter, token: 'abc').get<dynamic>('/ping');
    expect(adapter.requests.single.headers['Authorization'], 'Bearer abc');
  });

  test('sends no Authorization header without a token', () async {
    final adapter = _FakeAdapter();
    await dioWith(adapter).get<dynamic>('/ping');
    expect(
        adapter.requests.single.headers.containsKey('Authorization'), isFalse);
  });

  test('a failing token store rejects the request instead of hanging',
      () async {
    // Regression: an exception in the async AuthInterceptor left the
    // request pending forever (Dio ignores interceptor futures).
    final adapter = _FakeAdapter();
    final dio = createDio(env, _ThrowingTokens())..httpClientAdapter = adapter;

    await expectLater(
      guardApi(() => dio.get<dynamic>('/ping')).timeout(
        const Duration(seconds: 2),
      ),
      throwsA(isA<ApiUnexpected>()),
    );
    expect(adapter.requests, isEmpty);
  });

  test('rejects requests when no base URL is configured', () async {
    final adapter = _FakeAdapter();
    final dio = createDio(
      const AppEnvironment(flavor: Flavor.dev, demoMode: true),
      _Tokens(null),
    )..httpClientAdapter = adapter;

    await expectLater(
      guardApi(() => dio.get<dynamic>('/ping')),
      throwsA(isA<ApiNotConfigured>()),
    );
    expect(adapter.requests, isEmpty, reason: 'nothing reached the network');
  });

  group('error mapping', () {
    Future<ApiFailure> failureFor(_FakeAdapter adapter) async {
      try {
        await guardApi(() => dioWith(adapter).get<dynamic>('/ping'));
      } on ApiFailure catch (f) {
        return f;
      }
      fail('expected an ApiFailure');
    }

    test('401 → ApiUnauthorized (not retryable)', () async {
      final f = await failureFor(_FakeAdapter(status: 401));
      expect(f, isA<ApiUnauthorized>());
      expect(f.isRetryable, isFalse);
    });

    test('409 → ApiConflict', () async {
      expect(await failureFor(_FakeAdapter(status: 409)), isA<ApiConflict>());
    });

    test('422 → ApiValidation (not retryable)', () async {
      final f = await failureFor(_FakeAdapter(status: 422));
      expect(f, isA<ApiValidation>());
      expect(f.isRetryable, isFalse);
    });

    test('503 → ApiServerError (retryable)', () async {
      final f = await failureFor(_FakeAdapter(status: 503));
      expect(f, isA<ApiServerError>());
      expect(f.isRetryable, isTrue);
    });

    test('connection error → ApiUnreachable (retryable)', () async {
      final f = await failureFor(_FakeAdapter(fail: true));
      expect(f, isA<ApiUnreachable>());
      expect(f.isRetryable, isTrue);
    });
  });

  test('log interceptor redacts sensitive headers', () {
    final safe = RedactingLogInterceptor.redactHeaders({
      'Authorization': 'Bearer secret',
      'Cookie': 'session=1',
      'Accept': 'application/json',
    });
    expect(safe['Authorization'], '<redacted>');
    expect(safe['Cookie'], '<redacted>');
    expect(safe['Accept'], 'application/json');
  });
}
