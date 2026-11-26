import 'package:dio/dio.dart';

/// Typed network failure produced by [mapDioException]. Repositories catch
/// [DioException] and rethrow this, so the domain never sees Dio types.
sealed class ApiFailure implements Exception {
  const ApiFailure(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => '$runtimeType($statusCode): $message';
}

/// No base URL configured (demo mode / missing contract).
final class ApiNotConfigured extends ApiFailure {
  const ApiNotConfigured() : super('No API base URL is configured.');
}

/// Device offline, DNS failure, connection refused, TLS failure.
final class ApiUnreachable extends ApiFailure {
  const ApiUnreachable(super.message);
}

final class ApiTimeout extends ApiFailure {
  const ApiTimeout(super.message);
}

/// 401 — the session must be renewed; queued work is kept.
final class ApiUnauthorized extends ApiFailure {
  const ApiUnauthorized() : super('Session expired', statusCode: 401);
}

final class ApiForbidden extends ApiFailure {
  const ApiForbidden() : super('Forbidden', statusCode: 403);
}

/// 409 — the server holds a conflicting version.
final class ApiConflict extends ApiFailure {
  const ApiConflict(super.message) : super(statusCode: 409);
}

/// 422 — Laravel validation error: `{message, errors: {field: [msg]}}`.
final class ApiValidation extends ApiFailure {
  const ApiValidation(super.message, {this.errors = const {}})
      : super(statusCode: 422);

  final Map<String, List<String>> errors;
}

/// Other 4xx: the request is invalid and will not succeed if retried as-is.
/// The RDEX backend answers business errors with HTTP 400 `{message}`.
final class ApiRejected extends ApiFailure {
  const ApiRejected(super.message, {required int super.statusCode});
}

/// 5xx: retryable later.
final class ApiServerError extends ApiFailure {
  const ApiServerError(super.message, {required int super.statusCode});
}

final class ApiCancelled extends ApiFailure {
  const ApiCancelled() : super('Request cancelled');
}

final class ApiUnexpected extends ApiFailure {
  const ApiUnexpected(super.message);
}

extension ApiFailureRetry on ApiFailure {
  /// Whether retrying the same request later can succeed.
  bool get isRetryable => switch (this) {
        ApiUnreachable() || ApiTimeout() || ApiServerError() => true,
        _ => false,
      };
}

ApiFailure mapDioException(DioException e) {
  final inner = e.error;
  if (inner is ApiFailure) return inner;

  return switch (e.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.transformTimeout =>
      ApiTimeout(e.type.name),
    DioExceptionType.connectionError ||
    DioExceptionType.badCertificate =>
      ApiUnreachable(e.type.name),
    DioExceptionType.cancel => const ApiCancelled(),
    DioExceptionType.badResponse =>
      _fromStatus(e.response?.statusCode, e.response?.data),
    DioExceptionType.unknown => ApiUnexpected(e.message ?? 'unknown'),
  };
}

ApiFailure _fromStatus(int? status, Object? body) {
  final message = _serverMessage(body);
  return switch (status) {
    401 => const ApiUnauthorized(),
    403 => const ApiForbidden(),
    409 => ApiConflict(message ?? 'Conflict'),
    422 => ApiValidation(
        message ?? 'Validation failed',
        errors: _validationErrors(body),
      ),
    // 5xx bodies may carry internal details (exception text): never shown.
    final int s when s >= 500 => ApiServerError('Server error', statusCode: s),
    final int s when s >= 400 =>
      ApiRejected(message ?? 'Rejected', statusCode: s),
    _ => ApiUnexpected('Unexpected status $status'),
  };
}

/// The `message` of a JSON error body (`{message}` / `{success, message}`).
String? _serverMessage(Object? body) {
  if (body is Map && body['message'] is String) {
    final message = (body['message'] as String).trim();
    return message.isEmpty ? null : message;
  }
  return null;
}

Map<String, List<String>> _validationErrors(Object? body) {
  final errors = body is Map ? body['errors'] : null;
  if (errors is! Map) return const {};
  return {
    for (final entry in errors.entries)
      '${entry.key}': [
        if (entry.value is List)
          for (final m in entry.value as List) '$m'
        else
          '${entry.value}',
      ],
  };
}

/// Runs [call] and converts Dio errors into [ApiFailure].
Future<T> guardApi<T>(Future<T> Function() call) async {
  try {
    return await call();
  } on DioException catch (e) {
    throw mapDioException(e);
  }
}
