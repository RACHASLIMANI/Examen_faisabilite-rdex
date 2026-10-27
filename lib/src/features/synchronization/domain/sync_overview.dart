import 'package:freezed_annotation/freezed_annotation.dart';

import '../../fiches/domain/entities/fiche.dart';

part 'sync_overview.freezed.dart';

@freezed
abstract class SyncRunRecord with _$SyncRunRecord {
  const factory SyncRunRecord({
    required DateTime finishedAt,
    required int sent,
    required int failed,

    /// True for demo runs that contacted no server.
    required bool simulated,
  }) = _SyncRunRecord;
}

@freezed
abstract class SyncOverview with _$SyncOverview {
  const factory SyncOverview({
    /// Fiches waiting for (or failing) upload, or currently uploading.
    required List<Fiche> queue,
    required bool isRunning,
    required List<SyncRunRecord> history,
    @Default(0) int done,
    @Default(0) int total,
  }) = _SyncOverview;

  const SyncOverview._();

  int get pendingCount =>
      queue.where((f) => f.syncState != FicheSyncState.failed).length;
  int get failedCount =>
      queue.where((f) => f.syncState == FicheSyncState.failed).length;
  DateTime? get lastSyncAt => history.isEmpty ? null : history.first.finishedAt;
}
