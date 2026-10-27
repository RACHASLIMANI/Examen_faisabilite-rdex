/// Generic, schema-driven form definitions.
///
/// The official Diagnostic & Expertise form has NOT been provided yet. Any
/// schema with [FormSchema.isOfficial] == false is test content and must be
/// labelled as such in the UI.
library;

enum FieldKind {
  text,
  longText,
  yesNo,
  choice,
  number,
  date,
  photos,
  signature
}

class FieldOption {
  const FieldOption(this.value, this.labelKey);

  final String value;
  final String labelKey;
}

/// Shows a field only when another field holds [equals].
class VisibleWhen {
  const VisibleWhen(this.fieldKey, this.equals);

  final String fieldKey;
  final Object? equals;
}

class FieldDef {
  const FieldDef({
    required this.key,
    required this.labelKey,
    required this.kind,
    this.required = false,
    this.hintKey,
    this.options = const [],
    this.visibleWhen,
  });

  final String key;
  final String labelKey;
  final FieldKind kind;
  final bool required;
  final String? hintKey;
  final List<FieldOption> options;
  final VisibleWhen? visibleWhen;
}

class SectionDef {
  const SectionDef({
    required this.key,
    required this.titleKey,
    required this.fields,
    this.descriptionKey,
  });

  final String key;
  final String titleKey;
  final String? descriptionKey;
  final List<FieldDef> fields;
}

class FormSchema {
  const FormSchema({
    required this.id,
    required this.version,
    required this.isOfficial,
    required this.titleKey,
    required this.sections,
  });

  final String id;
  final int version;
  final bool isOfficial;
  final String titleKey;
  final List<SectionDef> sections;
}
