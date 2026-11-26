import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../../../auth/presentation/providers/session_controller.dart';
import '../../domain/entities/visite.dart';
import '../../domain/repositories/visite_report_generator.dart';
import '../../domain/repositories/visites_repository.dart';
import '../../domain/rules/engineer_completeness.dart';

/// Bridges to the GetIt composition root.
final visitesRepositoryProvider = Provider<VisitesRepository>(
  (ref) => getIt<VisitesRepository>(),
);

final visiteReportGeneratorProvider = Provider<VisiteReportGenerator>(
  (ref) => getIt<VisiteReportGenerator>(),
);

/// Selects the drafts space of the signed-in engineer. Every draft read
/// waits for it (deep links included).
final visitesAccountProvider = FutureProvider<void>((ref) {
  final matricule = ref.watch(currentMatriculeProvider);
  return ref.read(visitesRepositoryProvider).useAccount(matricule);
});

/// Local drafts of the signed-in engineer.
final localVisitesProvider = StreamProvider<List<VisiteDraft>>((ref) async* {
  await ref.watch(visitesAccountProvider.future);
  yield* ref.read(visitesRepositoryProvider).watchLocal();
});

final localVisiteProvider =
    Provider.family<AsyncValue<VisiteDraft?>, String>((ref, localId) {
  return ref.watch(localVisitesProvider).whenData((drafts) {
    for (final d in drafts) {
      if (d.localId == localId) return d;
    }
    return null;
  });
});

/// Filters of the Fiches page, applied to the values stored in SQLite.
enum FicheListFilter {
  toutes,
  brouillons,
  validees;

  bool matches(VisiteDraft v) => switch (this) {
        FicheListFilter.toutes => true,
        FicheListFilter.brouillons => v.status == VisiteStatus.brouillon ||
            v.status == VisiteStatus.rejetee,
        FicheListFilter.validees => v.isValidated,
      };
}

class VisitesQuery {
  const VisitesQuery({this.search = '', this.filter = FicheListFilter.toutes});

  final String search;
  final FicheListFilter filter;

  bool matchesSearch(VisiteDraft v) {
    final q = search.trim().toLowerCase();
    if (q.isEmpty) return true;
    return [
      v.numeroLocal,
      v.urgenceRef,
      v.context.affaireCode,
      v.context.siteCode,
      v.context.affaireTitle,
      v.context.clientName,
    ].any((s) => s != null && s.toLowerCase().contains(q));
  }
}

class VisitesQueryController extends Notifier<VisitesQuery> {
  @override
  VisitesQuery build() => const VisitesQuery();

  // ignore: avoid_setters_without_getters
  set search(String value) =>
      state = VisitesQuery(search: value, filter: state.filter);

  // ignore: avoid_setters_without_getters
  set filter(FicheListFilter value) =>
      state = VisitesQuery(search: state.search, filter: value);
}

final visitesQueryProvider =
    NotifierProvider<VisitesQueryController, VisitesQuery>(
  VisitesQueryController.new,
);

/// Fiches of the signed-in engineer stored on the device (created here or
/// downloaded), filtered and searched, most recent first.
final filteredLocalVisitesProvider =
    Provider<AsyncValue<List<VisiteDraft>>>((ref) {
  final query = ref.watch(visitesQueryProvider);
  return ref.watch(localVisitesProvider).whenData(
        (all) => [
          for (final v in all)
            if (query.filter.matches(v) && query.matchesSearch(v)) v,
        ],
      );
});

/// Server list (first page; the backend paginates by 20). Not called in an
/// offline session.
final remoteVisitesProvider = FutureProvider<VisitePage>((ref) async {
  ref.watch(currentMatriculeProvider);
  final search = ref.watch(visitesQueryProvider.select((q) => q.search));
  // Debounce typing: a newer query cancels this one.
  var cancelled = false;
  ref.onDispose(() => cancelled = true);
  await Future<void>.delayed(const Duration(milliseconds: 350));
  if (cancelled) throw StateError('cancelled');
  return ref.read(visitesRepositoryProvider).fetchPage(search: search);
});

// ------------------------------------------------------------------ editor

enum VisiteSaveStatus { saved, unsaved, saving, error }

class VisiteEditorState {
  const VisiteEditorState({
    required this.draft,
    this.step = 0,
    this.saveStatus = VisiteSaveStatus.saved,
    this.showErrors = false,
  });

  final VisiteDraft draft;
  final int step;
  final VisiteSaveStatus saveStatus;
  final bool showErrors;

  VisiteEditorState copyWith({
    VisiteDraft? draft,
    int? step,
    VisiteSaveStatus? saveStatus,
    bool? showErrors,
  }) =>
      VisiteEditorState(
        draft: draft ?? this.draft,
        step: step ?? this.step,
        saveStatus: saveStatus ?? this.saveStatus,
        showErrors: showErrors ?? this.showErrors,
      );
}

/// Edits one visit. Every change is autosaved locally shortly after, and
/// immediately on [flush] (app paused, editor closed, step change).
class VisiteEditorController extends AsyncNotifier<VisiteEditorState> {
  VisiteEditorController(this.localId);

  final String localId;
  static const _autosaveDelay = Duration(milliseconds: 800);
  Timer? _debounce;

  @override
  Future<VisiteEditorState> build() async {
    ref.onDispose(() => _debounce?.cancel());
    await ref.watch(visitesAccountProvider.future);
    final draft = await ref.read(visitesRepositoryProvider).findLocal(localId);
    if (draft == null) throw const VisiteException('visites.error_not_found');
    // Follow the stored draft (send, validation, download) so the editor
    // never re-saves stale server fields or photo flags, and becomes
    // read-only once the report is validated.
    ref.listen(localVisiteProvider(localId), (_, next) {
      final stored = next.value;
      final current = _current;
      if (stored == null || current == null) return;
      final editing = current.saveStatus != VisiteSaveStatus.saved;
      state = AsyncData(
        current.copyWith(
          draft: editing && stored.isEditable
              ? stored.copyWith(
                  header: current.draft.header,
                  presences: current.draft.presences,
                  blocs: current.draft.blocs,
                  checklist: current.draft.checklist,
                  context: current.draft.context,
                  photo1: _photo(stored.photo1, current.draft.photo1),
                  photo2: _photo(stored.photo2, current.draft.photo2),
                )
              : stored,
        ),
      );
    });
    return VisiteEditorState(draft: draft);
  }

  static VisitePhoto _photo(VisitePhoto stored, VisitePhoto edited) =>
      edited.localPath == stored.localPath &&
              edited.remoteUrl == stored.remoteUrl
          ? stored
          : edited;

  VisiteEditorState? get _current => state.value;

  void edit(VisiteDraft Function(VisiteDraft draft) change) {
    final current = _current;
    if (current == null || !current.draft.isEditable) return;
    state = AsyncData(
      current.copyWith(
        draft: change(current.draft),
        saveStatus: VisiteSaveStatus.unsaved,
      ),
    );
    _debounce?.cancel();
    _debounce = Timer(_autosaveDelay, () => unawaited(flush()));
  }

  void goToStep(int step) {
    final current = _current;
    if (current == null) return;
    state = AsyncData(current.copyWith(step: step));
    unawaited(flush());
  }

  /// Shows the step the server/local completeness check reported.
  void revealStep(CompletenessStep step) {
    final current = _current;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(step: editorStepOf(step), showErrors: true),
    );
  }

  /// "Enregistrer": writes the report now (even with nothing pending) and
  /// tells whether it is safely stored.
  Future<bool> save() async {
    final current = _current;
    if (current == null || !current.draft.isEditable) return false;
    if (current.saveStatus == VisiteSaveStatus.saved) {
      state = AsyncData(current.copyWith(saveStatus: VisiteSaveStatus.unsaved));
    }
    await flush();
    return _current?.saveStatus == VisiteSaveStatus.saved;
  }

  Future<void> flush() async {
    _debounce?.cancel();
    final current = _current;
    if (current == null ||
        !current.draft.isEditable ||
        current.saveStatus == VisiteSaveStatus.saved) {
      return;
    }
    final sent = current.draft;
    state = AsyncData(current.copyWith(saveStatus: VisiteSaveStatus.saving));
    try {
      final saved = await ref.read(visitesRepositoryProvider).saveLocal(sent);
      if (!ref.mounted) return;
      final latest = _current ?? current;
      final changedMeanwhile = !identical(latest.draft, sent);
      state = AsyncData(
        latest.copyWith(
          draft: changedMeanwhile ? latest.draft : saved,
          saveStatus: changedMeanwhile
              ? VisiteSaveStatus.unsaved
              : VisiteSaveStatus.saved,
        ),
      );
    } on Object {
      if (!ref.mounted) return;
      state = AsyncData(
        (_current ?? current).copyWith(saveStatus: VisiteSaveStatus.error),
      );
    }
  }
}

final visiteEditorProvider = AsyncNotifierProvider.autoDispose
    .family<VisiteEditorController, VisiteEditorState, String>(
  VisiteEditorController.new,
);

/// Editor steps (0-based, order of the form): 0 Informations générales ·
/// 1 Références (GPS, dates, durée, contraintes, ouvrages/blocs) ·
/// 2 Représentants · 3 Contexte prestation (1°) · 4 Conditions générales
/// (2°) · 5 Conditions dangereuses (3°) · 6 Perspectives (4°, photos,
/// completeness and engineer validation). Section 5° (director criteria)
/// is not shown on mobile.
const int visiteEditorStepCount = 7;

int editorStepOf(CompletenessStep step) => switch (step) {
      CompletenessStep.identification => 1,
      CompletenessStep.presences => 2,
      CompletenessStep.contexte => 3,
      CompletenessStep.conditions => 4,
      CompletenessStep.dangers => 5,
      CompletenessStep.perspectives => 6,
    };

// ----------------------------------------------------------------- actions

/// Long-running visit actions; `state` is true while one runs.
class VisiteActionsController extends Notifier<bool> {
  @override
  bool build() => false;

  Future<T> _run<T>(Future<T> Function(VisitesRepository repo) action) async {
    state = true;
    try {
      return await action(ref.read(visitesRepositoryProvider));
    } finally {
      if (ref.mounted) state = false;
    }
  }

  Future<VisiteDraft> send(String localId) => _run((r) async {
        final sent = await r.send(localId);
        ref.invalidate(remoteVisitesProvider);
        return sent;
      });

  Future<CompletenessStep?> validate(String localId) => _run((r) async {
        final step = await r.validateEngineer(localId);
        if (step == null) ref.invalidate(remoteVisitesProvider);
        return step;
      });

  Future<VisiteDraft> open(VisiteSummary summary) =>
      _run((r) => r.openRemote(summary));

  /// "Valider la fiche": validated by the server, queued (offline) or
  /// refused with the incomplete step.
  Future<ValidationOutcome> requestValidation(String localId) =>
      _run((r) async {
        final outcome = await r.requestValidation(localId);
        if (outcome is ValidationDone) ref.invalidate(remoteVisitesProvider);
        return outcome;
      });

  /// "Création fiche (Cas d'urgence)".
  Future<VisiteDraft> createEmergency({required String? structureName}) =>
      _run((r) => r.createEmergencyDraft(structureName: structureName));

  /// Links an emergency report to the real affair/site.
  Future<VisiteDraft> linkAffaire(String localId, VisiteContext context) =>
      _run((r) => r.linkAffaire(localId, context));

  Future<void> deleteRemote(String localId) => _run((r) async {
        await r.deleteRemote(localId);
        ref.invalidate(remoteVisitesProvider);
      });

  Future<void> deleteLocal(String localId) =>
      _run((r) => r.deleteLocal(localId, discardUnsent: true));

  Future<VisiteExistence> checkExistence(String affaire, String site) =>
      _run((r) => r.checkExistence(affaire, site));

  /// Creates the local draft, prefilled from the BRD when reachable.
  Future<VisiteDraft> create({
    required VisiteContext context,
    required int numeroVisite,
  }) =>
      _run((r) async {
        VisitePrefill? prefill;
        try {
          prefill = await r.fetchPrefill(context.affaireCode, context.siteCode);
        } on VisiteException {
          prefill = null; // Offline: the engineer fills everything.
        }
        return r.createDraft(
          context: context,
          numeroVisite: numeroVisite,
          prefill: prefill,
        );
      });
}

final visiteActionsProvider = NotifierProvider<VisiteActionsController, bool>(
  VisiteActionsController.new,
);

// --------------------------------------------------------------------- PDF

/// The report PDF of a local visit (photos read from disk, or downloaded
/// from their server URL when they were taken elsewhere).
final visitePdfProvider =
    FutureProvider.autoDispose.family<Uint8List, String>((ref, localId) async {
  await ref.watch(visitesAccountProvider.future);
  final draft = await ref.read(visitesRepositoryProvider).findLocal(localId);
  if (draft == null) throw const VisiteException('visites.error_not_found');
  final engineer = ref.read(sessionProvider).value;
  return ref.read(visiteReportGeneratorProvider).build(
        draft,
        chargeAffaire: draft.context.chargeAffaire ?? engineer?.fullName,
      );
});
