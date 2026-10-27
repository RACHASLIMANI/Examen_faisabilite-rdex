import 'dart:math';

/// The app currently runs on in-memory demonstration repositories: no backend
/// contract has been provided yet. Every demo repository lives under
/// `features/*/data/demo/` and is replaced (via provider overrides / new
/// implementations) once real Drift + Dio repositories exist.
const bool kDemoMode = true;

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
