import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'app.dart';
import 'core/config/app_environment.dart';
import 'core/config/flavor.dart';
import 'core/di/injection.dart';
import 'imports/core_imports.dart';

/// Shared startup for every flavor entry point (`main_dev.dart`, ...).
///
/// Order: bindings → error handlers → localization → configuration (load +
/// validate) → dependency graph → runApp. A configuration problem stops
/// startup and shows the list of problems instead of running half-configured.
Future<void> bootstrap(Flavor flavor) async {
  await runZonedGuarded(() => _start(flavor), (error, stackTrace) {
    AppLogger.error(
      'Unhandled asynchronous error',
      error: error,
      stackTrace: stackTrace,
      category: LogCategory.app,
    );
  });
}

Future<void> _start(Flavor flavor) async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  _installErrorHandlers();

  AppLogger.info(
    'Application bootstrap started',
    category: LogCategory.app,
    context: {'flavor': flavor.name},
  );

  await EasyLocalization.ensureInitialized();

  final AppEnvironment environment;
  try {
    environment = await loadEnvironment(flavor);
    await configureDependencies(environment);
  } on Object catch (error, stackTrace) {
    FlutterNativeSplash.remove();
    AppLogger.error(
      'Startup configuration failed',
      error: error,
      stackTrace: stackTrace,
      category: LogCategory.app,
    );
    runApp(ConfigurationErrorApp(error: error));
    return;
  }

  runApp(
    const LocalizationWrapper(
      child: StateWrapper(child: App()),
    ),
  );
  AppLogger.success('Application started', category: LogCategory.app);
}

/// Loads `env/<flavor>.env` and validates it.
Future<AppEnvironment> loadEnvironment(
  Flavor flavor, {
  DotEnv? source,
}) async {
  final env = source ?? dotenv;
  try {
    await env.load(fileName: flavor.envFile);
  } on EmptyEnvFileError {
    throw ConfigurationException(flavor, ['${flavor.envFile} is empty.']);
  } on FileNotFoundError {
    throw ConfigurationException(flavor, [
      'Missing ${flavor.envFile}: copy env/example.env and fill it in.',
    ]);
  }
  return AppEnvironment.fromVariables(flavor, Map.of(env.env));
}

void _installErrorHandlers() {
  FlutterError.onError = (details) {
    AppLogger.error(
      'Flutter framework error',
      error: details.exception,
      stackTrace: details.stack ?? StackTrace.current,
      category: LogCategory.app,
      context: {'library': details.library ?? 'unknown'},
    );
    FlutterError.presentError(details);
  };

  ui.PlatformDispatcher.instance.onError = (error, stackTrace) {
    AppLogger.error(
      'Unhandled platform error',
      error: error,
      stackTrace: stackTrace,
      category: LogCategory.app,
    );
    return false;
  };
}

/// Screen shown when configuration is invalid. Not localized on purpose: it
/// must work before anything else is initialized. Technical details are only
/// shown in debug/profile builds; release builds show a generic message.
class ConfigurationErrorApp extends StatelessWidget {
  const ConfigurationErrorApp({
    super.key,
    required this.error,
    this.showDetails = !kReleaseMode,
  });

  final Object error;
  final bool showDetails;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const Icon(Icons.settings_suggest_outlined, size: 40),
              const SizedBox(height: 16),
              const Text(
                'Configuration invalide / Invalid configuration',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              SelectableText(
                showDetails
                    ? error.toString()
                    : "L'application n'est pas correctement configurée. "
                        'Contactez le support. / The application is not '
                        'configured correctly. Please contact support.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
