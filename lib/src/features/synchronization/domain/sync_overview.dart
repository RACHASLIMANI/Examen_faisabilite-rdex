import '../../fiches/domain/entities/fiche.dart';

class SyncRunRecord {
  const SyncRunRecord({
    required this.finishedAt,
    required this.sent,
    required this.failed,
    required this.simulated,
  });

  final DateTime finishedAt;
  final int sent;
  final int failed;

  /// True for demo runs that contacted no server.
  final bool simulated;
}

class SyncOverview {
  const SyncOverview({
    required this.queue,
    required this.isRunning,
    required this.history,
    this.done = 0,
    this.total = 0,
  });

  /// Fiches waiting for (or failing) upload, or currently uploading.
  final List<Fiche> queue;
  final bool isRunning;
  final int done;
  final int total;
  final List<SyncRunRecord> history;

  int get pendingCount =>
      queue.where((f) => f.syncState != FicheSyncState.failed).length;
  int get failedCount =>
      queue.where((f) => f.syncState == FicheSyncState.failed).length;
  DateTime? get lastSyncAt => history.isEmpty ? null : history.first.finishedAt;
}
