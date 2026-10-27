import 'package:dio/dio.dart';

import '../../utils/logger.dart';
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

/// Adds the bearer token when one is stored. Session renewal on 401 is not
/// implemented: the authentication contract is unknown. A 401 surfaces as
/// [ApiUnauthorized] and callers keep their pending work.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokens);

  final TokenStore _tokens;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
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
