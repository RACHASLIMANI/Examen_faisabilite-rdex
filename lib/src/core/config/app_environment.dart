import 'package:freezed_annotation/freezed_annotation.dart';

import 'flavor.dart';

part 'app_environment.freezed.dart';

/// Validated, non-secret runtime configuration.
///
/// Values come from `env/<flavor>.env` (flutter_dotenv). Anything bundled in
/// the app can be extracted from the APK/IPA: never put secrets here.
@freezed
abstract class AppEnvironment with _$AppEnvironment {
  const factory AppEnvironment({
    required Flavor flavor,

    /// When true, the app runs on the in-memory demo repositories.
    required bool demoMode,

    /// Null until the backend contract is provided.
    Uri? apiBaseUrl,
    @Default(Duration(seconds: 15)) Duration connectTimeout,
    @Default(Duration(seconds: 30)) Duration receiveTimeout,

    /// Request/response metadata logging (always redacted).
    @Default(false) bool networkLogs,
  }) = _AppEnvironment;

  const AppEnvironment._();

  bool get isProduction => flavor == Flavor.prod;

  /// Parses and validates raw variables. Throws [ConfigurationException]
  /// listing every problem at once, so a broken config is fixed in one pass.
  factory AppEnvironment.fromVariables(
    Flavor flavor,
    Map<String, String> variables,
  ) {
    final problems = <String>[];

    String? read(String key) {
      final value = variables[key]?.trim();
      return (value == null || value.isEmpty) ? null : value;
    }

    bool? readBool(String key, {required bool required}) {
      final raw = read(key);
      if (raw == null) {
        if (required) problems.add('$key is required (true|false).');
        return null;
      }
      switch (raw.toLowerCase()) {
        case 'true':
          return true;
        case 'false':
          return false;
        default:
          problems.add('$key must be true or false, got "$raw".');
          return null;
      }
    }

    Duration? readMillis(String key) {
      final raw = read(key);
      if (raw == null) return null;
      final ms = int.tryParse(raw);
      if (ms == null || ms <= 0) {
        problems.add('$key must be a positive number of milliseconds.');
        return null;
      }
      return Duration(milliseconds: ms);
    }

    final demoMode = readBool('DEMO_MODE', required: true);
    final networkLogs = readBool('NETWORK_LOGS', required: false) ?? false;

    Uri? apiBaseUrl;
    final rawUrl = read('API_BASE_URL');
    if (rawUrl != null) {
      final uri = Uri.tryParse(rawUrl);
      if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
        problems.add('API_BASE_URL must be an absolute URL.');
      } else if (flavor != Flavor.dev && uri.scheme != 'https') {
        problems.add('API_BASE_URL must use https outside the dev flavor.');
      } else {
        apiBaseUrl = uri;
      }
    }

    if (!(demoMode ?? true) && rawUrl == null) {
      problems.add('API_BASE_URL is required when DEMO_MODE=false.');
    }
    if (flavor == Flavor.prod && (demoMode ?? false)) {
      problems.add('DEMO_MODE=true is not allowed in the prod flavor.');
    }
    if (flavor == Flavor.prod && networkLogs) {
      problems.add('NETWORK_LOGS=true is not allowed in the prod flavor.');
    }

    final connect = readMillis('API_CONNECT_TIMEOUT_MS');
    final receive = readMillis('API_RECEIVE_TIMEOUT_MS');

    if (problems.isNotEmpty) throw ConfigurationException(flavor, problems);

    return AppEnvironment(
      flavor: flavor,
      demoMode: demoMode!,
      apiBaseUrl: apiBaseUrl,
      connectTimeout: connect ?? const Duration(seconds: 15),
      receiveTimeout: receive ?? const Duration(seconds: 30),
      networkLogs: networkLogs,
    );
  }
}

class ConfigurationException implements Exception {
  const ConfigurationException(this.flavor, this.problems);

  final Flavor flavor;
  final List<String> problems;

  @override
  String toString() =>
      'Invalid configuration (${flavor.envFile}):\n- ${problems.join('\n- ')}';
}
