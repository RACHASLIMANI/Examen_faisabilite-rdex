import '../../../../core/forms/form_schema.dart';

/// TEST SCHEMA — NOT the official Diagnostic & Expertise form.
///
/// It only exercises the form engine (sections, conditional field, required
/// rules, photos, observations, conclusion, signature). Every label is shown
/// with a "non officiel" marker in the UI. Replace with the official schema
/// once provided and validated.
const FormSchema demoTestSchema = FormSchema(
  id: 'test-schema',
  version: 1,
  isOfficial: false,
  titleKey: 'test_form.title',
  sections: [
    SectionDef(
      key: 'visit',
      titleKey: 'test_form.visit_title',
      descriptionKey: 'test_form.visit_desc',
      fields: [
        FieldDef(
          key: 'visit_date',
          labelKey: 'test_form.visit_date',
          kind: FieldKind.date,
          required: true,
        ),
        FieldDef(
          key: 'attendees',
          labelKey: 'test_form.attendees',
          kind: FieldKind.longText,
          hintKey: 'test_form.attendees_hint',
        ),
      ],
    ),
    SectionDef(
      key: 'findings',
      titleKey: 'test_form.findings_title',
      fields: [
        FieldDef(
          key: 'has_defects',
          labelKey: 'test_form.has_defects',
          kind: FieldKind.yesNo,
          required: true,
        ),
        FieldDef(
          key: 'defects_description',
          labelKey: 'test_form.defects_description',
          kind: FieldKind.longText,
          required: true,
          visibleWhen: VisibleWhen('has_defects', true),
        ),
        FieldDef(
          key: 'example_choice',
          labelKey: 'test_form.example_choice',
          kind: FieldKind.choice,
          options: [
            FieldOption('a', 'test_form.option_a'),
            FieldOption('b', 'test_form.option_b'),
            FieldOption('c', 'test_form.option_c'),
          ],
        ),
        FieldDef(
          key: 'example_number',
          labelKey: 'test_form.example_number',
          kind: FieldKind.number,
        ),
      ],
    ),
    SectionDef(
      key: 'photos',
      titleKey: 'test_form.photos_title',
      fields: [
        FieldDef(
          key: 'photos',
          labelKey: 'test_form.photos',
          kind: FieldKind.photos,
          required: true,
        ),
      ],
    ),
    SectionDef(
      key: 'observations',
      titleKey: 'test_form.observations_title',
      fields: [
        FieldDef(
          key: 'observations',
          labelKey: 'test_form.observations',
          kind: FieldKind.longText,
          required: true,
        ),
      ],
    ),
    SectionDef(
      key: 'conclusion',
      titleKey: 'test_form.conclusion_title',
      fields: [
        FieldDef(
          key: 'conclusion',
          labelKey: 'test_form.conclusion',
          kind: FieldKind.longText,
          required: true,
        ),
        FieldDef(
          key: 'signature',
          labelKey: 'test_form.signature',
          kind: FieldKind.signature,
          required: true,
        ),
      ],
    ),
  ],
);
