import 'src/bootstrap.dart';
import 'src/core/config/flavor.dart';

/// Default entry point (`flutter run`): dev flavor.
/// Prefer the explicit `main_dev.dart` / `main_staging.dart` / `main_prod.dart`.
Future<void> main() => bootstrap(Flavor.dev);
