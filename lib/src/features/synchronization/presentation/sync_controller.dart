import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/connectivity/connectivity_controller.dart';
import '../../../core/di/core_providers.dart';
import '../../../core/di/injection.dart';
import '../../auth/presentation/providers/session_controller.dart';
import '../../visites/domain/entities/visite.dart';
import '../../visites/presentation/providers/visites_providers.dart';
import '../data/sync_engine.dart';
import '../domain/sync_overview.dart';

part 'sync_controller.freezed.dart';

/// Bridge to the GetIt composition root.
final syncEngineProvider = Provider<SyncEngine>((ref) => getIt<SyncEngine>());

@freezed
abstract class SyncRunState with _$SyncRunState {
  const factory SyncRunState({
    @Default(false) bool isRunning,
    @Default(0) int done,
    @Default(0) int total,
    @Default(<SyncRunRecord>[]) List<SyncRunRecord> history,
  }) = _SyncRunState;
}

/// Runs the [SyncEngine]: manually ("Synchroniser") and automatically when
/// the network comes back during an online session.
class SyncController extends Notifier<SyncRunState> {
  @override
  SyncRunState build() {
    ref.listen<bool>(connectivityProvider, (previous, online) {
      if (previous == false && online) unawaited(synchronize(auto: true));
    });
    return const SyncRunState();
  }

  bool get _canRun {
    final engineer = ref.read(sessionProvider).value;
    return !state.isRunning &&
        ref.read(connectivityProvider) &&
        engineer != null &&
        !engineer.offline;
  }

  Future<void> synchronize({bool auto = false}) async {
    if (!_canRun) return;
    final total = ref.read(syncOverviewProvider).sendableCount;
    if (auto && total == 0) return;
    state = state.copyWith(isRunning: true, done: 0, total: total);
    try {
      final report = await ref.read(syncEngineProvider).run();
      if (!ref.mounted) return;
      state = state.copyWith(
        done: report.sent + report.failed,
        history: [
          SyncRunRecord(
            finishedAt: report.finishedAt,
            sent: report.sent,
            failed: report.failed,
            simulated: ref.read(appEnvironmentProvider).demoMode,
            stoppedBy: report.stoppedBy,
            errors: report.errors,
          ),
          ...state.history,
        ],
      );
      ref.invalidate(remoteVisitesProvider);
    } finally {
      if (ref.mounted) state = state.copyWith(isRunning: false);
    }
  }
}

final syncControllerProvider = NotifierProvider<SyncController, SyncRunState>(
  SyncController.new,
);

final syncOverviewProvider = Provider<SyncOverview>((ref) {
  final run = ref.watch(syncControllerProvider);
  final visites =
      ref.watch(localVisitesProvider).value ?? const <VisiteDraft>[];
  return SyncOverview(
    queue: [
      for (final v in visites)
        if (v.isAwaitingSynchronization) v
    ],
    isRunning: run.isRunning,
    done: run.done,
    total: run.total,
    history: run.history,
  );
});
