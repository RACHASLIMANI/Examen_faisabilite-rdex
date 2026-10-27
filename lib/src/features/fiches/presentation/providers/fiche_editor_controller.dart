import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/forms/form_rules.dart';
import '../../../../core/forms/form_schema.dart';
import '../../domain/entities/fiche.dart';
import 'fiches_providers.dart';

enum SaveStatus { saved, unsaved, saving, error }

class FicheEditorState {
  const FicheEditorState({
    required this.fiche,
    required this.schema,
    required this.values,
    this.sectionIndex = 0,
    this.showErrors = false,
    this.saveStatus = SaveStatus.saved,
    this.lastSavedAt,
  });

  final Fiche fiche;
  final FormSchema schema;
  final FormValues values;
  final int sectionIndex;

  /// Errors appear only after the first validation attempt.
  final bool showErrors;
  final SaveStatus saveStatus;
  final DateTime? lastSavedAt;

  SectionDef get section => schema.sections[sectionIndex];
  bool get isFirst => sectionIndex == 0;
  bool get isLast => sectionIndex == schema.sections.length - 1;
  bool get isComplete => FormRules.isComplete(schema, values);

  FicheEditorState copyWith({
    FormValues? values,
    int? sectionIndex,
    bool? showErrors,
    SaveStatus? saveStatus,
    DateTime? lastSavedAt,
  }) {
    return FicheEditorState(
      fiche: fiche,
      schema: schema,
      values: values ?? this.values,
      sectionIndex: sectionIndex ?? this.sectionIndex,
      showErrors: showErrors ?? this.showErrors,
      saveStatus: saveStatus ?? this.saveStatus,
      lastSavedAt: lastSavedAt ?? this.lastSavedAt,
    );
  }
}

/// Edits one fiche. Answers are autosaved shortly after each change and
/// immediately when [flush] is called (app paused, editor closed).
class FicheEditorController extends AsyncNotifier<FicheEditorState> {
  FicheEditorController(this.localId);

  final String localId;
  static const _autosaveDelay = Duration(milliseconds: 800);
  Timer? _debounce;

  @override
  Future<FicheEditorState> build() async {
    ref.onDispose(() => _debounce?.cancel());
    final fiche = await ref.read(fichesRepositoryProvider).findById(localId);
    if (fiche == null) throw StateError('fiche.not_found');
    return FicheEditorState(
      fiche: fiche,
      schema: ref.read(activeSchemaProvider),
      values: Map.of(fiche.values),
      lastSavedAt: fiche.updatedAt,
    );
  }

  FicheEditorState? get _current => state.value;

  void setValue(String key, Object? value) {
    final current = _current;
    if (current == null || !current.fiche.isEditable) return;
    final values = Map<String, Object?>.of(current.values)..[key] = value;
    state = AsyncData(
      current.copyWith(values: values, saveStatus: SaveStatus.unsaved),
    );
    _debounce?.cancel();
    _debounce = Timer(_autosaveDelay, flush);
  }

  void goToSection(int index) {
    final current = _current;
    if (current == null) return;
    final bounded = index.clamp(0, current.schema.sections.length - 1);
    state = AsyncData(current.copyWith(sectionIndex: bounded));
    unawaited(flush());
  }

  Future<void> flush() async {
    _debounce?.cancel();
    final current = _current;
    if (current == null ||
        !current.fiche.isEditable ||
        current.saveStatus == SaveStatus.saved) {
      return;
    }
    state = AsyncData(current.copyWith(saveStatus: SaveStatus.saving));
    try {
      final values = FormRules.pruneHidden(current.schema, current.values);
      await ref.read(fichesRepositoryProvider).saveDraft(localId, values);
      if (!ref.mounted) return;
      final latest = _current ?? current;
      state = AsyncData(
        latest.copyWith(
          saveStatus: latest.saveStatus == SaveStatus.unsaved
              ? SaveStatus.unsaved
              : SaveStatus.saved,
          lastSavedAt: DateTime.now(),
        ),
      );
    } on Object {
      if (!ref.mounted) return;
      state = AsyncData((_current ?? current).copyWith(
        saveStatus: SaveStatus.error,
      ));
    }
  }

  /// Returns false (and reveals errors) when required answers are missing.
  Future<bool> validate() async {
    final current = _current;
    if (current == null) return false;
    if (!current.isComplete) {
      final firstIncomplete = current.schema.sections.indexWhere(
        (s) => !FormRules.isSectionComplete(s, current.values),
      );
      state = AsyncData(
        current.copyWith(showErrors: true, sectionIndex: firstIncomplete),
      );
      return false;
    }
    await flush();
    await ref.read(fichesRepositoryProvider).validate(localId);
    return true;
  }
}

final ficheEditorProvider = AsyncNotifierProvider.autoDispose
    .family<FicheEditorController, FicheEditorState, String>(
  FicheEditorController.new,
);

/// Creates drafts (normal or emergency) for the signed-in engineer.
class FicheCreationController extends Notifier<bool> {
  @override
  bool build() => false;

  Future<String> create({
    required String authorName,
    FicheContext? context,
    EmergencyInfo? emergency,
  }) async {
    state = true;
    try {
      final fiche = await ref.read(fichesRepositoryProvider).createDraft(
            schemaId: ref.read(activeSchemaProvider).id,
            authorName: authorName,
            context: context,
            emergency: emergency,
          );
      return fiche.localId;
    } finally {
      if (ref.mounted) state = false;
    }
  }
}

final ficheCreationProvider = NotifierProvider<FicheCreationController, bool>(
  FicheCreationController.new,
);
