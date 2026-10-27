import '../../imports/imports.dart';

/// State middleware: logs meaningful Riverpod updates (skips noisy init spam).
base class AppProviderObserver extends ProviderObserver {
  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    AppLogger.provider(
      'Riverpod provider updated',
      context: {
        'provider': context.provider.toString(),
        'previousType': previousValue.runtimeType.toString(),
        'newType': newValue.runtimeType.toString(),
      },
    );
  }

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) {
    AppLogger.provider(
      'Riverpod provider failed',
      context: {'provider': context.provider.toString()},
      error: error,
      stackTrace: stackTrace,
    );
  }
}

/// A wrapper to initialize the chosen State Management library.
class StateWrapper extends StatelessWidget {
  final Widget child;

  const StateWrapper({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      observers: [AppProviderObserver()],
      // Riverpod 3 retries failed providers automatically. Disabled: retries
      // of network writes must be decided by the sync engine (idempotency).
      retry: (_, __) => null,
      child: child,
    );
  }
}
