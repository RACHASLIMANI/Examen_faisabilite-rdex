import 'package:freezed_annotation/freezed_annotation.dart';

import '../../visites/domain/entities/visite.dart';

part 'sync_overview.freezed.dart';

@freezed
abstract class SyncRunRecord with _$SyncRunRecord {
  const factory SyncRunRecord({
    required DateTime finishedAt,
    required int sent,
    required int failed,

    /// True for demo runs (in-memory server simulation).
    required bool simulated,

    /// Message key when the run stopped early (offline, session expired…).
    String? stoppedBy,

    /// (report label, message) of each failed item.
    @Default(<(String, String)>[]) List<(String, String)> errors,
  }) = _SyncRunRecord;
}

@freezed
abstract class SyncOverview with _$SyncOverview {
  const factory SyncOverview({
    /// Reports with work for the server (unsent changes, queued
    /// validation) and emergency reports waiting for an affair link.
    required List<VisiteDraft> queue,
    required bool isRunning,
    required List<SyncRunRecord> history,
    @Default(0) int done,
    @Default(0) int total,
  }) = _SyncOverview;

  const SyncOverview._();

  int get pendingCount => queue
      .where(
        (v) => v.syncState != VisiteSyncState.failed && !v.needsAffaireLink,
      )
      .length;
  int get failedCount =>
      queue.where((v) => v.syncState == VisiteSyncState.failed).length;
  int get toLinkCount => queue.where((v) => v.needsAffaireLink).length;

  /// Items a run can send now.
  int get sendableCount => queue.where((v) => !v.needsAffaireLink).length;
  DateTime? get lastSyncAt => history.isEmpty ? null : history.first.finishedAt;
}
