import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/connectivity/connectivity_controller.dart';
import '../../../core/demo/demo.dart';
import '../../fiches/domain/entities/fiche.dart';
import '../../fiches/presentation/providers/fiches_providers.dart';
import '../domain/sync_overview.dart';

class SyncRunState {
  const SyncRunState({
    this.isRunning = false,
    this.done = 0,
    this.total = 0,
    this.history = const [],
  });

  final bool isRunning;
  final int done;
  final int total;
  final List<SyncRunRecord> history;

  SyncRunState copyWith({
    bool? isRunning,
    int? done,
    int? total,
    List<SyncRunRecord>? history,
  }) =>
      SyncRunState(
        isRunning: isRunning ?? this.isRunning,
        done: done ?? this.done,
        total: total ?? this.total,
        history: history ?? this.history,
      );
}

/// DEMO synchronization: walks the queue item by item and marks fiches as
/// synced WITHOUT contacting any server. The UI labels the run as simulated.
/// The real engine (outbox, idempotency keys, server acknowledgement) is
/// specified in the `flutter-sync-engine` skill and waits for the backend
/// contract.
class SyncController extends Notifier<SyncRunState> {
  @override
  SyncRunState build() => SyncRunState(
        history: [
          SyncRunRecord(
            finishedAt:
                DateTime.now().subtract(const Duration(days: 1, hours: 2)),
            sent: 2,
            failed: 1,
            simulated: true,
          ),
        ],
      );

  Future<void> synchronize() async {
    if (state.isRunning || !ref.read(connectivityProvider)) return;
    final repo = ref.read(demoFichesRepositoryProvider);
    final queue = repo.snapshot
        .where(
          (f) =>
              f.syncState == FicheSyncState.pending ||
              f.syncState == FicheSyncState.failed,
        )
        .toList();
    state = state.copyWith(isRunning: true, done: 0, total: queue.length);

    var sent = 0;
    var failed = 0;
    for (final fiche in queue) {
      if (!ref.mounted) return;
      repo.setSyncState(fiche.localId, FicheSyncState.uploading);
      await demoLatency(900);
      if (!ref.mounted) return;
      if (!ref.read(connectivityProvider)) {
        // Connection lost mid-run: the item goes back to the queue, untouched.
        repo.setSyncState(
          fiche.localId,
          FicheSyncState.failed,
          error: 'sync.error_offline',
        );
        failed++;
      } else {
        repo.setSyncState(fiche.localId, FicheSyncState.synced);
        sent++;
      }
      state = state.copyWith(done: state.done + 1);
    }

    state = state.copyWith(
      isRunning: false,
      history: [
        SyncRunRecord(
          finishedAt: DateTime.now(),
          sent: sent,
          failed: failed,
          simulated: true,
        ),
        ...state.history,
      ],
    );
  }
}

final syncControllerProvider = NotifierProvider<SyncController, SyncRunState>(
  SyncController.new,
);

final syncOverviewProvider = Provider<SyncOverview>((ref) {
  final run = ref.watch(syncControllerProvider);
  final fiches = ref.watch(fichesProvider).value ?? const <Fiche>[];
  return SyncOverview(
    queue: [
      for (final f in fiches)
        if (f.syncState == FicheSyncState.pending ||
            f.syncState == FicheSyncState.failed ||
            f.syncState == FicheSyncState.uploading)
          f,
    ],
    isRunning: run.isRunning,
    done: run.done,
    total: run.total,
    history: run.history,
  );
});
