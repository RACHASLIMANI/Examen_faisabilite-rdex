import 'package:injectable/injectable.dart';

/// Injectable environment of the in-memory demonstration repositories.
const String demoEnv = 'demo';
const Environment demo = Environment(demoEnv);

/// Injectable environment of the repositories backed by the RDEX API
/// (`DEMO_MODE=false`).
const String liveEnv = 'live';
const Environment live = Environment(liveEnv);
