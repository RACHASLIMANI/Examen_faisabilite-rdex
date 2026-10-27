import 'package:visite_pre_rdex/src/core/forms/form_rules.dart';
import 'package:visite_pre_rdex/src/core/forms/form_schema.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const conditional = FieldDef(
    key: 'details',
    labelKey: 'details',
    kind: FieldKind.longText,
    required: true,
    visibleWhen: VisibleWhen('flag', true),
  );
  const section = SectionDef(
    key: 's',
    titleKey: 's',
    fields: [
      FieldDef(
        key: 'flag',
        labelKey: 'flag',
        kind: FieldKind.yesNo,
        required: true,
      ),
      conditional,
      FieldDef(key: 'optional', labelKey: 'o', kind: FieldKind.text),
    ],
  );
  const schema = FormSchema(
    id: 't',
    version: 1,
    isOfficial: false,
    titleKey: 't',
    sections: [section],
  );

  group('FormRules.hasValue', () {
    test('treats blank strings and empty lists as missing', () {
      expect(FormRules.hasValue(null), isFalse);
      expect(FormRules.hasValue('   '), isFalse);
      expect(FormRules.hasValue(const <Object>[]), isFalse);
      expect(FormRules.hasValue('x'), isTrue);
      expect(FormRules.hasValue(false), isTrue, reason: '"Non" is an answer');
    });
  });

  group('conditional fields', () {
    test('hidden required field does not block the section', () {
      final missing = FormRules.missingRequired(section, {'flag': false});
      expect(missing, isEmpty);
    });

    test('visible required field blocks the section until filled', () {
      expect(
        FormRules.missingRequired(section, {'flag': true}).map((f) => f.key),
        ['details'],
      );
      expect(
        FormRules.isSectionComplete(section, {'flag': true, 'details': 'ok'}),
        isTrue,
      );
    });

    test('pruneHidden drops answers of hidden fields', () {
      final pruned = FormRules.pruneHidden(schema, {
        'flag': false,
        'details': 'stale answer',
        'optional': 'kept',
      });
      expect(pruned.containsKey('details'), isFalse);
      expect(pruned['optional'], 'kept');
    });
  });

  test('isComplete reflects every section', () {
    expect(FormRules.isComplete(schema, const {}), isFalse);
    expect(FormRules.isComplete(schema, {'flag': false}), isTrue);
  });
}
