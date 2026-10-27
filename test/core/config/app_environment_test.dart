import 'dart:io';

import 'package:visite_pre_rdex/src/core/config/app_environment.dart';
import 'package:visite_pre_rdex/src/core/config/flavor.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  List<String> problemsOf(Flavor flavor, Map<String, String> vars) {
    try {
      AppEnvironment.fromVariables(flavor, vars);
      return const [];
    } on ConfigurationException catch (e) {
      return e.problems;
    }
  }

  test('dev demo configuration with defaults', () {
    final env = AppEnvironment.fromVariables(Flavor.dev, {
      'DEMO_MODE': 'true',
      'API_BASE_URL': '',
    });
    expect(env.demoMode, isTrue);
    expect(env.apiBaseUrl, isNull);
    expect(env.connectTimeout, const Duration(seconds: 15));
    expect(env.receiveTimeout, const Duration(seconds: 30));
    expect(env.networkLogs, isFalse);
    expect(env.isProduction, isFalse);
  });

  test('parses URL, timeouts and logs', () {
    final env = AppEnvironment.fromVariables(Flavor.staging, {
      'DEMO_MODE': 'false',
      'API_BASE_URL': 'https://api.staging.example',
      'API_CONNECT_TIMEOUT_MS': '5000',
      'API_RECEIVE_TIMEOUT_MS': '9000',
      'NETWORK_LOGS': 'true',
    });
    expect(env.apiBaseUrl, Uri.parse('https://api.staging.example'));
    expect(env.connectTimeout, const Duration(seconds: 5));
    expect(env.receiveTimeout, const Duration(seconds: 9));
    expect(env.networkLogs, isTrue);
  });

  test('DEMO_MODE is required and must be a boolean', () {
    expect(problemsOf(Flavor.dev, {}), contains(contains('DEMO_MODE')));
    expect(
      problemsOf(Flavor.dev, {'DEMO_MODE': 'yes'}),
      contains(contains('DEMO_MODE must be true or false')),
    );
  });

  test('live mode requires an API URL', () {
    expect(
      problemsOf(Flavor.dev, {'DEMO_MODE': 'false'}),
      contains(contains('API_BASE_URL is required')),
    );
  });

  test('https is mandatory outside dev; dev may use http', () {
    expect(
      problemsOf(Flavor.staging, {
        'DEMO_MODE': 'false',
        'API_BASE_URL': 'http://10.0.0.2:8080',
      }),
      contains(contains('https')),
    );
    expect(
      problemsOf(Flavor.dev, {
        'DEMO_MODE': 'false',
        'API_BASE_URL': 'http://10.0.0.2:8080',
      }),
      isEmpty,
    );
  });

  test('prod refuses demo mode and network logs', () {
    final problems = problemsOf(Flavor.prod, {
      'DEMO_MODE': 'true',
      'NETWORK_LOGS': 'true',
    });
    expect(problems, contains(contains('DEMO_MODE=true is not allowed')));
    expect(problems, contains(contains('NETWORK_LOGS=true is not allowed')));
  });

  test('reports every problem at once', () {
    final problems = problemsOf(Flavor.staging, {
      'DEMO_MODE': 'maybe',
      'API_BASE_URL': 'not a url',
      'API_CONNECT_TIMEOUT_MS': '-1',
    });
    expect(problems.length, greaterThanOrEqualTo(3));
  });

  test('bundled example file documents every variable the loader reads', () {
    const required = [
      'DEMO_MODE',
      'API_BASE_URL',
      'API_CONNECT_TIMEOUT_MS',
      'API_RECEIVE_TIMEOUT_MS',
      'NETWORK_LOGS',
    ];
    final example = _readExample();
    for (final key in required) {
      expect(example, contains('$key='), reason: key);
    }
  });
}

String _readExample() {
  // Runs from the package root under `flutter test`.
  return File('env/example.env').readAsStringSync();
}
