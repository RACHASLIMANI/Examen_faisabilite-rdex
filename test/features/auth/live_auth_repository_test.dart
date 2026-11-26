import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visite_pre_rdex/src/core/config/app_environment.dart';
import 'package:visite_pre_rdex/src/core/config/flavor.dart';
import 'package:visite_pre_rdex/src/core/database/app_database.dart';
import 'package:visite_pre_rdex/src/core/network/dio_factory.dart';
import 'package:visite_pre_rdex/src/core/security/session_events.dart';
import 'package:visite_pre_rdex/src/features/auth/data/live/live_auth_repository.dart';
import 'package:visite_pre_rdex/src/features/auth/data/local/offline_accounts.dart';
import 'package:visite_pre_rdex/src/features/auth/domain/repositories/auth_repository.dart';

import '../../helpers/affaire_site_privilege_fixture.dart';
import '../../helpers/fake_http.dart';

/// `UserResource` shape.
const _user = {
  'nom': 'BENALI',
  'prenom': 'Karim',
  'matricule': '012345',
  'email': '',
  'role': 'Ingénieur',
  'nomPrenom': 'BENALI Karim',
  'direction': 'DDE',
  'structure': {'nom': 'CDE ALGER', 'code': '01'},
  'nom_agence': 'CDE ALGER',
  'profile': {'code': 'ING', 'libelle': 'Ingénieur'},
  'fonction': 'Ingénieur',
};

class _MemoryStorage extends Fake implements FlutterSecureStorage {
  final Map<String, String> values = {};

  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async =>
      values[key];

  @override
  Future<void> write({
    required String key,
    required String? value,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async =>
      value == null ? values.remove(key) : values[key] = value;

  @override
  Future<void> delete({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async =>
      values.remove(key);
}

void main() {
  // Some tests simulate two launches, each with its OWN in-memory database
  // (separate executors, no shared file): not the race drift warns about.
  // The app opens one AppDatabase (DI singleton).
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late RoutedAdapter http;
  late MemoryTokenStore tokens;
  late _MemoryStorage storage;
  late SessionEvents events;
  late AppDatabase db;

  tearDown(() async => db.close());

  LiveAuthRepository build(Map<String, Object> routes) {
    http = RoutedAdapter(routes);
    tokens = MemoryTokenStore();
    storage = _MemoryStorage();
    events = SessionEvents();
    db = AppDatabase(NativeDatabase.memory());
    final dio = createDio(
      AppEnvironment(
        flavor: Flavor.dev,
        demoMode: false,
        apiBaseUrl: Uri.parse('http://rdex.test/api/'),
      ),
      tokens,
      events,
    )..httpClientAdapter = http;
    // Few PBKDF2 rounds in tests (the app uses 210 000).
    final offline = OfflineAccounts(db, storage)..iterations = 1000;
    return LiveAuthRepository(dio, tokens, storage, offline);
  }

  test('sign in: POST login without token, store token, GET user', () async {
    final repo = build({
      'POST login': (
        200,
        {
          'message': 'Successfully logged in',
          'data': {'token': '5|secret'},
        }
      ),
      'GET user': (200, {'message': 'ok', 'data': _user}),
      'GET privilege/affaire_site': (200, affaireSitePrivilegeOk),
    });

    final engineer = await repo.signIn(matricule: ' 012345 ', password: 'pw');

    expect(engineer.matricule, '012345');
    expect(engineer.fullName, 'BENALI Karim');
    expect(engineer.structure, 'CDE ALGER');
    expect(engineer.role, 'Ingénieur');
    expect(engineer.direction, 'DDE');
    expect(tokens.token, '5|secret');
    final login = http.requests.first;
    expect(login.data, {'matricule': '012345', 'password': 'pw'});
    expect(login.headers.containsKey('Authorization'), isFalse);
    expect(http.requests[1].headers['Authorization'], 'Bearer 5|secret');
    expect(http.calls[2], 'GET privilege/affaire_site');
    expect(storage.values.values.join(), isNot(contains('pw')),
        reason: 'the password is never stored');
  });

  test('refused credentials (HTTP 422) → error_invalid, nothing stored',
      () async {
    final repo = build({
      'POST login': (422, {'message': "Quelque chose s'est mal passé !"}),
    });
    await expectLater(
      repo.signIn(matricule: 'x', password: 'y'),
      throwsA(
        isA<AuthException>()
            .having((e) => e.messageKey, 'key', 'auth.error_invalid'),
      ),
    );
    expect(tokens.token, isNull);
  });

  test('restore: revoked token (401) clears the session and signals it',
      () async {
    final repo = build({
      'GET user': (401, {'success': false, 'message': 'Unauthorized Request.'}),
    });
    tokens.token = 'old';
    var signalled = false;
    events.onUnauthorized.listen((_) => signalled = true);

    expect(await repo.restoreSession(), isNull);
    await Future<void>.delayed(Duration.zero);
    expect(tokens.token, isNull);
    expect(signalled, isTrue);
  });

  test('restore offline keeps the cached profile and the token', () async {
    final online = build({
      'POST login': (
        200,
        {
          'data': {'token': 't'}
        }
      ),
      'GET user': (200, {'data': _user}),
      'GET privilege/affaire_site': (200, affaireSitePrivilegeOk),
    });
    await online.signIn(matricule: '012345', password: 'pw');
    final cached = Map.of(storage.values);

    final offline = build({
      'GET user': (503, {'message': 'down'})
    });
    storage.values.addAll(cached);
    tokens.token = 't';
    final engineer = await offline.restoreSession();
    expect(engineer?.matricule, '012345');
    expect(tokens.token, 't');
  });

  test('sign out always clears local data, even if the server fails', () async {
    final repo = build({
      'POST logout': (500, {'message': 'boom'})
    });
    tokens.token = 't';
    storage.values['auth.profile'] = '{}';
    await repo.signOut();
    expect(tokens.token, isNull);
    expect(storage.values, isEmpty);
  });

  group('offline sign-in ("Se connecter hors ligne")', () {
    Map<String, Object> onlineRoutes() => {
          'POST login': (
            200,
            {
              'data': {'token': 't'}
            }
          ),
          'GET user': (200, {'data': _user}),
          'GET privilege/affaire_site': (200, affaireSitePrivilegeOk),
        };

    test('works after one online sign-in, without any request', () async {
      final repo = build(onlineRoutes());
      await repo.signIn(matricule: '012345', password: 'S3cret!');
      await repo.signOut();
      final before = http.requests.length;

      final engineer =
          await repo.signInOffline(matricule: '012345', password: 'S3cret!');

      expect(engineer.offline, isTrue);
      expect(engineer.fullName, 'BENALI Karim');
      expect(http.requests.length, before, reason: 'no network call');
    });

    test('the password itself is never stored', () async {
      final repo = build(onlineRoutes());
      await repo.signIn(matricule: '012345', password: 'S3cret!');
      final everything = [
        ...storage.values.values,
        ...(await db.select(db.localUsers).get()).map((u) => u.profileJson),
      ].join('|');
      expect(everything, isNot(contains('S3cret!')));
      expect(storage.values.keys, contains('auth.offline.v1.012345'));
    });

    test('wrong password is refused', () async {
      final repo = build(onlineRoutes());
      await repo.signIn(matricule: '012345', password: 'S3cret!');
      await expectLater(
        repo.signInOffline(matricule: '012345', password: 'wrong'),
        throwsA(
          isA<AuthException>()
              .having((e) => e.messageKey, 'key', 'auth.error_invalid'),
        ),
      );
    });

    test('an engineer who never signed in online is refused', () async {
      final repo = build(onlineRoutes());
      await expectLater(
        repo.signInOffline(matricule: '999999', password: 'x'),
        throwsA(
          isA<AuthException>().having(
            (e) => e.messageKey,
            'key',
            'auth.error_offline_unknown',
          ),
        ),
      );
      expect(http.requests, isEmpty);
    });

    test('an offline session is restored as offline, without network',
        () async {
      final repo = build(onlineRoutes());
      await repo.signIn(matricule: '012345', password: 'S3cret!');
      await repo.signInOffline(matricule: '012345', password: 'S3cret!');
      final before = http.requests.length;

      final restored = await repo.restoreSession();
      expect(restored?.offline, isTrue);
      expect(restored?.matricule, '012345');
      expect(http.requests.length, before);
    });
  });

  test('5 wrong offline passwords lock offline sign-in (even the right one)',
      () async {
    final repo = build({
      'POST login': (
        200,
        {
          'data': {'token': 't'}
        }
      ),
      'GET user': (200, {'data': _user}),
      'GET privilege/affaire_site': (200, affaireSitePrivilegeOk),
    });
    await repo.signIn(matricule: '012345', password: 'S3cret!');
    for (var i = 0; i < 5; i++) {
      await expectLater(
        repo.signInOffline(matricule: '012345', password: 'bad'),
        throwsA(isA<AuthException>()),
      );
    }
    await expectLater(
      repo.signInOffline(matricule: '012345', password: 'S3cret!'),
      throwsA(
        isA<AuthException>()
            .having((e) => e.messageKey, 'key', 'auth.error_offline_locked'),
      ),
    );
  });

  test('a password refused online stops unlocking the device offline',
      () async {
    var refuse = false;
    final repo = build({
      'POST login': (RequestOptions r) => refuse
          ? (422, {'message': 'refusé'})
          : (
              200,
              {
                'data': {'token': 't'}
              }
            ),
      'GET user': (200, {'data': _user}),
      'GET privilege/affaire_site': (200, affaireSitePrivilegeOk),
    });
    await repo.signIn(matricule: '012345', password: 'old');
    refuse = true; // password changed on the server
    await expectLater(
      repo.signIn(matricule: '012345', password: 'old'),
      throwsA(isA<AuthException>()),
    );
    await expectLater(
      repo.signInOffline(matricule: '012345', password: 'old'),
      throwsA(isA<AuthException>()),
    );
  });

  test('PBKDF2-HMAC-SHA256 matches the RFC 7914 test vector', () {
    // RFC 7914 §11: P="passwd", S="salt", c=1, dkLen=64 (first 16 bytes).
    final dk = pbkdf2('passwd'.codeUnits, 'salt'.codeUnits, 1, 64);
    expect(
      dk.sublist(0, 16).map((b) => b.toRadixString(16).padLeft(2, '0')).join(),
      '55ac046e56e3089fec1691c22544b605',
    );
  });
}
