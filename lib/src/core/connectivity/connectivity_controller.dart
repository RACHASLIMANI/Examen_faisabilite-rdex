import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether the backend is believed reachable.
///
/// Demo implementation: a manual switch (Profile screen) so the offline UI can
/// be reviewed. The real implementation will combine the connectivity hint
/// with the outcome of actual API calls — connectivity alone does not prove the
/// backend is reachable.
class ConnectivityController extends Notifier<bool> {
  @override
  bool build() => true;

  // ignore: avoid_setters_without_getters
  set online(bool value) => state = value;
}

final connectivityProvider = NotifierProvider<ConnectivityController, bool>(
  ConnectivityController.new,
);
