import 'package:dio/dio.dart';

import '../../utils/logger.dart';
import '../security/session_events.dart';
import '../security/token_store.dart';
import 'api_failure.dart';

/// Rejects requests early when no base URL is configured, instead of letting
/// Dio fail on a relative path.
class RequireBaseUrlInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final absolute = Uri.tryParse(options.path)?.hasScheme ?? false;
    if (options.baseUrl.isEmpty && !absolute) {
      return handler.reject(
        DioException(
          requestOptions: options,
          error: const ApiNotConfigured(),
          type: DioExceptionType.unknown,
        ),
      );
    }
    handler.next(options);
  }
}

/// Adds the bearer token when one is stored. The RDEX backend issues Sanctum
/// personal tokens without refresh: a 401 on an authenticated request ends
/// the session through [SessionEvents]. It still surfaces as
/// [ApiUnauthorized] and callers keep their pending work (local drafts).
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokens, [this._events]);

  final TokenStore _tokens;
  final SessionEvents? _events;

  /// Requests marked with this extra never carry a token (login).
  static const anonymous = 'auth.anonymous';
  static const _authenticated = 'auth.sent_token';

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401 &&
        err.requestOptions.extra[_authenticated] == true) {
      _events?.unauthorized();
    }
    handler.next(err);
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // The token is only for the API host: absolute URLs returned by the
    // server (e.g. photo `previewUrl`) on another host never receive it.
    final apiHost = Uri.tryParse(options.baseUrl)?.host ?? '';
    if (options.extra[anonymous] == true ||
        (options.uri.host.isNotEmpty && options.uri.host != apiHost)) {
      handler.next(options);
      return;
    }
    // Dio ignores the Future of an async interceptor: an uncaught error here
    // would leave the request pending forever. Always complete the handler.
    final String? token;
    try {
      token = await _tokens.readAccessToken();
    } on Object catch (error, stackTrace) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: error,
          stackTrace: stackTrace,
          message: 'Unable to read the access token',
        ),
      );
      return;
    }
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
      options.extra[_authenticated] = true;
    }
    handler.next(options);
  }
}

/// Logs request metadata only: method, path, status, duration. Bodies,
/// query values and sensitive headers are never written to the log.
class RedactingLogInterceptor extends Interceptor {
  static const _startKey = 'redacting_log.start';

  static const sensitiveHeaders = {
    'authorization',
    'cookie',
    'set-cookie',
    'proxy-authorization',
  };

  /// Headers safe to print, with sensitive values replaced.
  static Map<String, Object?> redactHeaders(Map<String, dynamic> headers) => {
        for (final entry in headers.entries)
          entry.key: sensitiveHeaders.contains(entry.key.toLowerCase())
              ? '<redacted>'
              : entry.value,
      };

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_startKey] = DateTime.now();
    AppLogger.info(
      'http ${options.method} ${options.uri.path}',
      category: LogCategory.backend,
      context: {'headers': redactHeaders(options.headers)},
    );
    handler.next(options);
  }

  @override
  void onResponse(
      Response<dynamic> response, ResponseInterceptorHandler handler) {
    _log(response.requestOptions, response.statusCode);
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _log(err.requestOptions, err.response?.statusCode, error: err.type.name);
    handler.next(err);
  }

  void _log(RequestOptions options, int? status, {String? error}) {
    final start = options.extra[_startKey];
    final ms = start is DateTime
        ? DateTime.now().difference(start).inMilliseconds
        : null;
    AppLogger.info(
      'http ${options.method} ${options.uri.path} -> ${status ?? error}',
      category: LogCategory.backend,
      context: {'durationMs': ms},
    );
  }
}
