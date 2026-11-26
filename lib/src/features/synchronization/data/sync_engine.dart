import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../core/database/app_database.dart';
import '../../../core/security/session_scope.dart';
import '../../visites/domain/entities/visite.dart';
import '../../visites/domain/repositories/visites_repository.dart';

/// Result of one synchronization run.
class SyncRunReport {
  const SyncRunReport({
    required this.finishedAt,
    required this.sent,
    required this.failed,
    this.stoppedBy,
    this.errors = const [],
  });

  final DateTime finishedAt;
  final int sent;
  final int failed;

  /// Message key when the run stopped early (offline session, expired
  /// session, unreachable server).
  final String? stoppedBy;

  /// (report label, message) of each failed item.
  final List<(String, String)> errors;
}

/// Sends pending work to the RDEX server, one report at a time.
///
/// The queue is persistent: reports with unsent changes and queued
/// validations live in SQLite (`local_visites`), and every attempt is
/// recorded in `sync_operations` (attempts, last error, last attempt).
/// Nothing local is removed by a run; a report is `synced` only after the
/// server acknowledged it (see `VisitesRepositoryImpl`). Creation is
/// resumable without duplicates (`createKnownIds`).
@lazySingleton
class SyncEngine {
  SyncEngine(this._visites, this._db, this._session);

  final VisitesRepository _visites;
  final AppDatabase _db;
  final SessionScope _session;

  static const opSend = 'send';
  static const opValidate = 'validate';

  /// Errors that stop the whole run (retrying other items is pointless).
  static const _fatal = {
    'visites.error_network',
    'visites.error_session',
    'visites.error_offline_session',
    'visites.error_not_configured',
  };

  Future<SyncRunReport> run() async {
    if (_session.offline) {
      return SyncRunReport(
        finishedAt: DateTime.now(),
        sent: 0,
        failed: 0,
        stoppedBy: 'visites.error_offline_session',
      );
    }
    var sent = 0;
    var failed = 0;
    String? stoppedBy;
    final errors = <(String, String)>[];

    for (final d in await _visites.pendingWork()) {
      final label = d.numeroLocal ?? d.context.affaireCode;
      try {
        if (d.isEditable && d.hasUnsentChanges) {
          await _attempt(d, opSend, () => _visites.send(d.localId));
        }
        if (d.validationPending) {
          final step = await _attempt(
            d,
            opValidate,
            () => _visites.validateEngineer(d.localId),
          );
          if (step != null) {
            failed++;
            errors.add((label, 'visites.error_validation_incomplete'));
            continue;
          }
        }
        sent++;
      } on VisiteException catch (e) {
        failed++;
        errors.add((label, e.serverMessage ?? e.messageKey));
        if (_fatal.contains(e.messageKey)) {
          stoppedBy = e.messageKey;
          break;
        }
      }
    }
    return SyncRunReport(
      finishedAt: DateTime.now(),
      sent: sent,
      failed: failed,
      stoppedBy: stoppedBy,
      errors: errors,
    );
  }

  /// Runs one operation, recording the attempt; the record is removed only
  /// after success.
  Future<T> _attempt<T>(
    VisiteDraft d,
    String op,
    Future<T> Function() action,
  ) async {
    final owner = _session.matricule ?? '_anonymous';
    try {
      final result = await action();
      // The server answered: no retry pending for this operation (an
      // incomplete validation is reported on the report itself).
      await (_db.delete(_db.syncOperations)
            ..where((o) => o.localId.equals(d.localId) & o.op.equals(op)))
          .go();
      return result;
    } on VisiteException catch (e) {
      await _db.transaction(() async {
        final existing = await (_db.select(_db.syncOperations)
              ..where((o) => o.localId.equals(d.localId) & o.op.equals(op)))
            .getSingleOrNull();
        if (existing == null) {
          await _db.into(_db.syncOperations).insert(
                SyncOperationsCompanion.insert(
                  ownerMatricule: owner,
                  localId: d.localId,
                  op: op,
                  attempts: const Value(1),
                  lastError: Value(e.serverMessage ?? e.messageKey),
                  createdAt: DateTime.now(),
                  lastAttemptAt: Value(DateTime.now()),
                ),
              );
        } else {
          await (_db.update(_db.syncOperations)
                ..where((o) => o.id.equals(existing.id)))
              .write(
            SyncOperationsCompanion(
              attempts: Value(existing.attempts + 1),
              lastError: Value(e.serverMessage ?? e.messageKey),
              lastAttemptAt: Value(DateTime.now()),
            ),
          );
        }
      });
      rethrow;
    }
  }

  /// Recorded failed attempts per report (for the Synchronisation screen).
  Future<Map<String, SyncOperation>> failures() async {
    final rows = await (_db.select(_db.syncOperations)
          ..where(
            (o) => o.ownerMatricule.equals(_session.matricule ?? '_anonymous'),
          ))
        .get();
    return {for (final r in rows) r.localId: r};
  }
}
