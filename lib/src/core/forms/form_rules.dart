import 'form_schema.dart';

typedef FormValues = Map<String, Object?>;

/// Pure form rules — no Flutter, no I/O — so they are trivially unit-tested.
abstract final class FormRules {
  static bool isVisible(FieldDef field, FormValues values) {
    final condition = field.visibleWhen;
    if (condition == null) return true;
    return values[condition.fieldKey] == condition.equals;
  }

  static bool hasValue(Object? value) => switch (value) {
        null => false,
        final String s => s.trim().isNotEmpty,
        final Iterable<Object?> list => list.isNotEmpty,
        _ => true,
      };

  /// Required, visible fields of [section] that are still empty.
  static List<FieldDef> missingRequired(
    SectionDef section,
    FormValues values,
  ) =>
      [
        for (final field in section.fields)
          if (field.required &&
              isVisible(field, values) &&
              !hasValue(values[field.key]))
            field,
      ];

  static bool isSectionComplete(SectionDef section, FormValues values) =>
      missingRequired(section, values).isEmpty;

  static int completedSections(FormSchema schema, FormValues values) =>
      schema.sections.where((s) => isSectionComplete(s, values)).length;

  static bool isComplete(FormSchema schema, FormValues values) =>
      completedSections(schema, values) == schema.sections.length;

  /// Removes values of fields hidden by their condition, so stale answers are
  /// never submitted.
  static FormValues pruneHidden(FormSchema schema, FormValues values) {
    final result = Map<String, Object?>.of(values);
    for (final section in schema.sections) {
      for (final field in section.fields) {
        if (!isVisible(field, values)) result.remove(field.key);
      }
    }
    return result;
  }
}
