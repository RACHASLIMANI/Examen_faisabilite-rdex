import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/di/environments.dart';
import '../../../../core/network/api_failure.dart';
import '../../../../core/network/interceptors.dart';
import '../../../../core/security/token_store.dart';
import '../../domain/entities/engineer.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../../utils/logger.dart';
import '../../../../core/network/affaire_site_privilege.dart';
import '../local/offline_accounts.dart';
import 'user_dto.dart';

/// RDEX Sanctum authentication (`AuthController`):
/// - `POST login {matricule, password}` → `{message, data: {token}}`;
///   any refusal is HTTP 422 `{message}` (unknown user, no RDEX privilege or
///   wrong password are deliberately indistinguishable);
/// - `GET user` → `{message, data: UserResource}`;
/// - `GET privilege/affaire_site` establishes affaire/site visibility before
///   listing affairs (same step as the legacy web app after login);
/// - `POST logout` deletes the current token.
///
/// The token lives in the platform keystore; the password is never stored.
/// The last profile is cached (keystore) so the engineer can keep working on
/// local drafts offline.
@live
@LazySingleton(as: AuthRepository)
class LiveAuthRepository implements AuthRepository {
  LiveAuthRepository(this._dio, this._tokens, this._storage, this._offline);

  final Dio _dio;
  final TokenStore _tokens;
  final FlutterSecureStorage _storage;
  final OfflineAccounts _offline;

  static const _profileKey = 'auth.profile';

  /// `online` | `offline` (session restored as it was opened).
  static const _modeKey = 'auth.mode';
  static const _offlineMatriculeKey = 'auth.offline_matricule';

  @override
  Future<Engineer> signIn({
    required String matricule,
    required String password,
  }) async {
    final String token;
    try {
      final response = await guardApi(
        () => _dio.post<Map<String, dynamic>>(
          'login',
          data: {'matricule': matricule.trim(), 'password': password},
          options: Options(extra: {AuthInterceptor.anonymous: true}),
        ),
      );
      final data = response.data?['data'];
      final value = data is Map ? data['token'] : null;
      if (value is! String || value.isEmpty) {
        throw const AuthException('auth.error_generic');
      }
      token = value;
    } on ApiValidation {
      // Password refused by the server (changed, or account deactivated):
      // the old offline verifier must stop unlocking the device.
      await _offline.forget(matricule);
      throw const AuthException('auth.error_invalid');
    } on ApiFailure catch (failure) {
      throw AuthException(_messageKey(failure));
    }

    await _tokens.writeAccessToken(token);
    final Engineer engineer;
    try {
      engineer = await _fetchProfile();
      await ensureAffaireSitePrivilege(_dio);
    } on Object {
      // A half-open session (token without profile) is never kept.
      await _clearLocal();
      rethrow;
    }
    await _storage.write(key: _modeKey, value: 'online');
    try {
      // Enables "Se connecter hors ligne" for this engineer (verifier only).
      await _offline.remember(engineer, password);
    } on Object catch (error, stack) {
      // The online session is valid; only offline sign-in stays unavailable.
      AppLogger.error(
        'offline verifier not stored',
        category: LogCategory.auth,
        error: error,
        stackTrace: stack,
      );
    }
    return engineer;
  }

  @override
  Future<Engineer> signInOffline({
    required String matricule,
    required String password,
  }) async {
    final Engineer? engineer;
    try {
      engineer = await _offline.verify(matricule, password);
    } on OfflineLockedException {
      throw const AuthException('auth.error_offline_locked');
    }
    if (engineer == null) {
      final known = await _offline.profile(matricule) != null;
      throw AuthException(
        known ? 'auth.error_invalid' : 'auth.error_offline_unknown',
      );
    }
    await _storage.write(key: _modeKey, value: 'offline');
    await _storage.write(key: _offlineMatriculeKey, value: engineer.matricule);
    return engineer;
  }

  @override
  Future<Engineer?> restoreSession() async {
    if (await _storage.read(key: _modeKey) == 'offline') {
      final matricule = await _storage.read(key: _offlineMatriculeKey);
      if (matricule == null) return null;
      return (await _offline.profile(matricule))?.copyWith(offline: true);
    }
    final token = await _tokens.readAccessToken();
    if (token == null || token.isEmpty) return null;
    try {
      final engineer = await _fetchProfile();
      await ensureAffaireSitePrivilege(_dio);
      return engineer;
    } on AuthException catch (e) {
      if (e.messageKey == 'auth.error_session_expired') {
        await _clearLocal();
        return null;
      }
      // Offline or server down: keep working with the cached profile; with
      // none, no half-open session (token left behind) is kept.
      final cached = await _cachedProfile();
      if (cached == null) await _clearLocal();
      return cached;
    }
  }

  @override
  Future<void> signOut() async {
    if (await _storage.read(key: _modeKey) == 'offline') {
      // Offline session: no server call.
      await _clearLocal();
      return;
    }
    try {
      await guardApi(() => _dio.post<void>('logout'));
    } on ApiFailure {
      // Best effort: the local session is always closed.
    } finally {
      await _clearLocal();
    }
  }

  Future<Engineer> _fetchProfile() async {
    try {
      final response =
          await guardApi(() => _dio.get<Map<String, dynamic>>('user'));
      final data = response.data?['data'];
      if (data is! Map<String, dynamic>) {
        throw const AuthException('auth.error_generic');
      }
      final engineer = UserDto.toEngineer(data);
      await _storage.write(
        key: _profileKey,
        value: jsonEncode(engineer.toJson()),
      );
      return engineer;
    } on ApiUnauthorized {
      throw const AuthException('auth.error_session_expired');
    } on ApiFailure catch (failure) {
      throw AuthException(_messageKey(failure));
    }
  }

  Future<Engineer?> _cachedProfile() async {
    final raw = await _storage.read(key: _profileKey);
    if (raw == null) return null;
    try {
      return Engineer.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on Object {
      return null;
    }
  }

  Future<void> _clearLocal() async {
    await _tokens.clear();
    await _storage.delete(key: _profileKey);
    await _storage.delete(key: _modeKey);
    await _storage.delete(key: _offlineMatriculeKey);
  }

  static String _messageKey(ApiFailure failure) => switch (failure) {
        ApiUnreachable() || ApiTimeout() => 'auth.error_network',
        ApiNotConfigured() => 'auth.error_not_configured',
        ApiUnauthorized() => 'auth.error_session_expired',
        _ => 'auth.error_generic',
      };
}
