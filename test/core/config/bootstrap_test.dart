import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:visite_pre_rdex/src/bootstrap.dart';
import 'package:visite_pre_rdex/src/core/config/app_environment.dart';
import 'package:visite_pre_rdex/src/core/config/flavor.dart';
import 'package:flutter_test/flutter_test.dart';

/// DotEnv whose `load` fails (missing / empty file) or serves fixed values.
class _FakeDotEnv extends DotEnv {
  _FakeDotEnv({this.failure, this.values = const {}});

  final Error? failure;
  final Map<String, String> values;

  @override
  Future<void> load({
    String fileName = '.env',
    List<String> overrideWithFiles = const [],
    Map<String, String> mergeWith = const {},
    bool isOptional = false,
    Parser parser = const Parser(),
  }) async {
    if (failure != null) throw failure!;
  }

  @override
  Map<String, String> get env => values;
}

void main() {
  group('loadEnvironment', () {
    test('missing file → ConfigurationException naming the file', () async {
      await expectLater(
        loadEnvironment(
          Flavor.staging,
          source: _FakeDotEnv(failure: FileNotFoundError('env/staging.env')),
        ),
        throwsA(
          isA<ConfigurationException>().having(
            (e) => e.problems.single,
            'problem',
            contains('Missing env/staging.env'),
          ),
        ),
      );
    });

    test('empty file → its own message', () async {
      await expectLater(
        loadEnvironment(
          Flavor.dev,
          source: _FakeDotEnv(failure: EmptyEnvFileError()),
        ),
        throwsA(
          isA<ConfigurationException>().having(
            (e) => e.problems.single,
            'problem',
            contains('is empty'),
          ),
        ),
      );
    });

    test('valid file → validated environment', () async {
      final env = await loadEnvironment(
        Flavor.dev,
        source: _FakeDotEnv(values: {'DEMO_MODE': 'true'}),
      );
      expect(env.flavor, Flavor.dev);
      expect(env.demoMode, isTrue);
    });
  });

  group('ConfigurationErrorApp', () {
    const error = ConfigurationException(Flavor.prod, ['API_BASE_URL missing']);

    testWidgets('shows the problems in development builds', (tester) async {
      await tester.pumpWidget(
        const ConfigurationErrorApp(error: error, showDetails: true),
      );
      expect(find.textContaining('API_BASE_URL missing'), findsOneWidget);
    });

    testWidgets('hides technical details in release builds', (tester) async {
      await tester.pumpWidget(
        const ConfigurationErrorApp(error: error, showDetails: false),
      );
      expect(find.textContaining('API_BASE_URL'), findsNothing);
      expect(find.textContaining('Contactez le support'), findsOneWidget);
    });
  });
}
