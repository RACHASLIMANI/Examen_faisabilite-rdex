import 'dart:async';

import 'package:injectable/injectable.dart';

/// Session-wide signals raised by the network layer. The session controller
/// listens and ends the session; repositories never navigate themselves.
@lazySingleton
class SessionEvents {
  final StreamController<void> _unauthorized =
      StreamController<void>.broadcast();

  /// Emits when an authenticated request is answered with HTTP 401 (token
  /// revoked or deleted server side — Sanctum tokens never expire by time).
  Stream<void> get onUnauthorized => _unauthorized.stream;

  void unauthorized() {
    if (!_unauthorized.isClosed) _unauthorized.add(null);
  }

  @disposeMethod
  Future<void> dispose() => _unauthorized.close();
}
