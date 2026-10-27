import 'dart:math';

/// Helpers for the in-memory demonstration repositories under
/// `features/*/data/demo/`. Whether the app runs on demo data is decided by
/// `AppEnvironment.demoMode` (DEMO_MODE in `env/<flavor>.env`).

/// Simulated I/O latency so loading states are visible during design review.
Future<void> demoLatency([int milliseconds = 350]) =>
    Future<void>.delayed(Duration(milliseconds: milliseconds));

final Random _random = Random.secure();

/// Random v4-style identifier for demo records. The real implementation will
/// use the `uuid` package.
String demoId() {
  String hex(int bytes) => List.generate(
        bytes,
        (_) => _random.nextInt(256).toRadixString(16).padLeft(2, '0'),
      ).join();
  return '${hex(4)}-${hex(2)}-4${hex(2).substring(1)}-${hex(2)}-${hex(6)}';
}
