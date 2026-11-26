import 'dart:convert';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/engineer.dart';

/// Engineers who signed in online on this device, for "Se connecter hors
/// ligne".
///
/// The password is never stored: a PBKDF2-HMAC-SHA256 verifier (random
/// 16-byte salt) is kept in the platform keystore; the profile is in
/// SQLite (`local_users`). Offline sign-in has no time limit (user
/// decision 2026-11-02).
@lazySingleton
class OfflineAccounts {
  OfflineAccounts(this._db, this._storage);

  final AppDatabase _db;
  final FlutterSecureStorage _storage;

  /// OWASP 2023 recommendation for PBKDF2-HMAC-SHA256.
  static const int defaultIterations = 210000;
  int iterations = defaultIterations;

  static String _key(String matricule) =>
      'auth.offline.v1.${matricule.trim().toUpperCase()}';
  static String _failKey(String matricule) =>
      'auth.offline.fail.${matricule.trim().toUpperCase()}';

  /// Wrong passwords allowed before a lockout (then 5 min, doubling, max 1 h).
  static const int maxAttempts = 5;

  /// Removes the verifier (the server refused this password: changed
  /// password or deactivated account — the old one must stop working).
  Future<void> forget(String matricule) async {
    await _storage.delete(key: _key(matricule));
    await _storage.delete(key: _failKey(matricule));
  }

  /// After a successful ONLINE sign-in.
  Future<void> remember(Engineer engineer, String password) async {
    final salt = _randomBytes(16);
    final hash = await _derive(password, salt, iterations);
    await _storage.write(
      key: _key(engineer.matricule),
      value: jsonEncode({
        'salt': base64Encode(salt),
        'hash': base64Encode(hash),
        'iterations': iterations,
      }),
    );
    await _db.into(_db.localUsers).insertOnConflictUpdate(
          LocalUsersCompanion.insert(
            matricule: engineer.matricule.trim().toUpperCase(),
            profileJson: jsonEncode(engineer.copyWith(offline: false).toJson()),
            lastOnlineLogin: DateTime.now(),
          ),
        );
  }

  /// The stored profile when [password] matches the verifier of
  /// [matricule]; null otherwise (unknown engineer or wrong password).
  ///
  /// Throws [OfflineLockedException] after [maxAttempts] wrong passwords
  /// (persisted in the keystore, so restarting the app does not reset it).
  Future<Engineer?> verify(String matricule, String password) async {
    final failRaw = await _storage.read(key: _failKey(matricule));
    final fails = failRaw == null
        ? const <String, dynamic>{}
        : jsonDecode(failRaw) as Map<String, dynamic>;
    final lockedUntil = DateTime.tryParse('${fails['lockedUntil'] ?? ''}');
    if (lockedUntil != null && lockedUntil.isAfter(DateTime.now())) {
      throw OfflineLockedException(lockedUntil);
    }
    final raw = await _storage.read(key: _key(matricule));
    final user = await (_db.select(_db.localUsers)
          ..where((u) => u.matricule.equals(matricule.trim().toUpperCase())))
        .getSingleOrNull();
    if (raw == null || user == null) return null;
    final stored = jsonDecode(raw) as Map<String, dynamic>;
    final salt = base64Decode(stored['salt'] as String);
    final expected = base64Decode(stored['hash'] as String);
    final actual = await _derive(
      password,
      salt,
      (stored['iterations'] as num).toInt(),
    );
    if (!_constantTimeEquals(expected, actual)) {
      final count = ((fails['count'] as num?)?.toInt() ?? 0) + 1;
      DateTime? lock;
      if (count >= maxAttempts) {
        final minutes = (5 * (1 << (count - maxAttempts))).clamp(5, 60);
        lock = DateTime.now().add(Duration(minutes: minutes));
      }
      await _storage.write(
        key: _failKey(matricule),
        value: jsonEncode({
          'count': count,
          if (lock != null) 'lockedUntil': lock.toIso8601String(),
        }),
      );
      return null;
    }
    await _storage.delete(key: _failKey(matricule));
    return Engineer.fromJson(
      jsonDecode(user.profileJson) as Map<String, dynamic>,
    ).copyWith(offline: true);
  }

  Future<Engineer?> profile(String matricule) async {
    final user = await (_db.select(_db.localUsers)
          ..where((u) => u.matricule.equals(matricule.trim().toUpperCase())))
        .getSingleOrNull();
    return user == null
        ? null
        : Engineer.fromJson(
            jsonDecode(user.profileJson) as Map<String, dynamic>,
          );
  }

  static Uint8List _randomBytes(int n) {
    final random = Random.secure();
    return Uint8List.fromList(List.generate(n, (_) => random.nextInt(256)));
  }

  /// PBKDF2 off the UI isolate (hundreds of thousands of HMAC rounds).
  static Future<Uint8List> _derive(
    String password,
    List<int> salt,
    int iterations,
  ) =>
      Isolate.run(() => pbkdf2(utf8.encode(password), salt, iterations, 32));

  static bool _constantTimeEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }
}

/// PBKDF2-HMAC-SHA256 (RFC 8018).
Uint8List pbkdf2(
  List<int> password,
  List<int> salt,
  int iterations,
  int length,
) {
  final hmac = Hmac(sha256, password);
  final out = BytesBuilder();
  var block = 1;
  while (out.length < length) {
    final saltBlock = [
      ...salt,
      (block >> 24) & 0xff,
      (block >> 16) & 0xff,
      (block >> 8) & 0xff,
      block & 0xff,
    ];
    var u = hmac.convert(saltBlock).bytes;
    final t = List<int>.of(u);
    for (var i = 1; i < iterations; i++) {
      u = hmac.convert(u).bytes;
      for (var j = 0; j < t.length; j++) {
        t[j] ^= u[j];
      }
    }
    out.add(t);
    block++;
  }
  return Uint8List.fromList(out.toBytes().sublist(0, length));
}

/// Too many wrong offline passwords: retry after [until].
class OfflineLockedException implements Exception {
  const OfflineLockedException(this.until);

  final DateTime until;
}
