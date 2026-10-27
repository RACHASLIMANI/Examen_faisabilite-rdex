import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/forms/form_rules.dart';
import '../../../../core/forms/form_schema.dart';
import '../../domain/entities/fiche.dart';

part 'fiche_editor_state.freezed.dart';

enum SaveStatus { saved, unsaved, saving, error }

@freezed
abstract class FicheEditorState with _$FicheEditorState {
  const factory FicheEditorState({
    required Fiche fiche,
    required FormSchema schema,
    required FormValues values,
    @Default(0) int sectionIndex,

    /// Errors appear only after the first validation attempt.
    @Default(false) bool showErrors,
    @Default(SaveStatus.saved) SaveStatus saveStatus,
    DateTime? lastSavedAt,
  }) = _FicheEditorState;

  const FicheEditorState._();

  SectionDef get section => schema.sections[sectionIndex];
  bool get isFirst => sectionIndex == 0;
  bool get isLast => sectionIndex == schema.sections.length - 1;
  bool get isComplete => FormRules.isComplete(schema, values);
}
