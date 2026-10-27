import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:visite_pre_rdex/src/core/connectivity/connectivity_controller.dart';
import 'package:visite_pre_rdex/src/features/fiches/data/demo/demo_fiches_repository.dart';
import 'package:visite_pre_rdex/src/features/fiches/domain/entities/fiche.dart';
import 'package:visite_pre_rdex/src/features/fiches/presentation/providers/fiches_providers.dart';
import 'package:visite_pre_rdex/src/features/synchronization/presentation/sync_controller.dart';
import 'package:flutter_test/flutter_test.dart';

// testWidgets is used only for its fake clock (tester.pump advances time).
void main() {
  late DemoFichesRepository repo;
  late ProviderContainer container;

  setUp(() {
    repo = DemoFichesRepository();
    container = ProviderContainer.test(
      overrides: [demoFichesRepositoryProvider.overrideWithValue(repo)],
      retry: (_, __) => null,
    );
  });

  Set<String> queuedIds() => repo.snapshot
      .where(
        (f) =>
            f.syncState == FicheSyncState.pending ||
            f.syncState == FicheSyncState.failed,
      )
      .map((f) => f.localId)
      .toSet();

  testWidgets('uploads each queued fiche once and deletes nothing', (
    tester,
  ) async {
    final before = repo.snapshot.length;
    final queued = queuedIds();
    expect(queued, isNotEmpty);

    container.read(syncControllerProvider.notifier).synchronize();
    await tester.pump(const Duration(seconds: 10));

    expect(repo.snapshot.length, before, reason: 'sync never deletes fiches');
    for (final f in repo.snapshot.where((f) => queued.contains(f.localId))) {
      expect(f.syncState, FicheSyncState.synced);
    }
    final run = container.read(syncControllerProvider);
    expect(run.isRunning, isFalse);
    expect(run.history.first.sent, queued.length);
    expect(run.history.first.simulated, isTrue);
  });

  testWidgets('does not start while offline', (tester) async {
    final queued = queuedIds();
    container.read(connectivityProvider.notifier).online = false;
    container.read(syncControllerProvider.notifier).synchronize();
    await tester.pump(const Duration(seconds: 10));

    expect(queuedIds(), queued);
    expect(container.read(syncControllerProvider).history.length, 1);
  });

  testWidgets('connection lost mid-run keeps remaining fiches queued', (
    tester,
  ) async {
    final before = repo.snapshot.length;
    container.read(syncControllerProvider.notifier).synchronize();
    await tester.pump(const Duration(milliseconds: 100));
    container.read(connectivityProvider.notifier).online = false;
    await tester.pump(const Duration(seconds: 10));

    final failed = repo.snapshot
        .where((f) => f.syncState == FicheSyncState.failed)
        .toList();
    expect(failed, isNotEmpty);
    expect(failed.every((f) => f.syncError == 'sync.error_offline'), isTrue);
    expect(repo.snapshot.length, before);
  });
}
