import 'package:dio/dio.dart';

import '../config/app_environment.dart';
import '../security/session_events.dart';
import '../security/token_store.dart';
import 'interceptors.dart';

/// Builds the single configured [Dio] used by every remote data source.
/// No endpoint is defined here: paths belong to data sources and must come
/// from the verified backend contract.
Dio createDio(
  AppEnvironment env,
  TokenStore tokens, [
  SessionEvents? sessionEvents,
]) {
  final dio = Dio(
    BaseOptions(
      baseUrl: env.apiBaseUrl?.toString() ?? '',
      connectTimeout: env.connectTimeout,
      receiveTimeout: env.receiveTimeout,
      sendTimeout: env.receiveTimeout,
      headers: const {'Accept': 'application/json'},
    ),
  );
  dio.interceptors.addAll([
    RequireBaseUrlInterceptor(),
    AuthInterceptor(tokens, sessionEvents),
    if (env.networkLogs && !env.isProduction) RedactingLogInterceptor(),
  ]);
  return dio;
}
