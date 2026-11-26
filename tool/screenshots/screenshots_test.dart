// Design-review screenshots (not part of the regular test suite).
//
//   flutter test tool/screenshots/screenshots_test.dart --update-goldens
//
// Writes PNGs to tool/screenshots/out/ (git-ignored).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:visite_pre_rdex/src/design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test/helpers/pump_app.dart';

Future<void> _loadFonts() async {
  Future<void> load(String family, List<Future<ByteData>> data) async {
    final loader = FontLoader(family);
    data.forEach(loader.addFont);
    await loader.load();
  }

  ByteData file(String path) =>
      ByteData.sublistView(File(path).readAsBytesSync());

  await load('IBMPlexSans', [
    for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold'])
      Future.value(file('assets/fonts/IBMPlexSans-$w.ttf')),
  ]);
  await load('IBMPlexMono', [
    for (final w in ['Regular', 'Medium'])
      Future.value(file('assets/fonts/IBMPlexMono-$w.ttf')),
  ]);
  // Package icon fonts are registered as `packages/<package>/<family>`.
  for (final family in ['IconsaxPlusLinear', 'IconsaxPlusBold']) {
    await load('packages/iconsax_plus/$family', [
      rootBundle.load('packages/iconsax_plus/fonts/$family.ttf'),
    ]);
  }
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root != null) {
    await load('MaterialIcons', [
      Future.value(
        file(
            '$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf'),
      ),
    ]);
  }
}

Future<void> _shot(WidgetTester tester, String name) async {
  await settle(tester, 10);
  await expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('out/$name.png'),
  );
}

/// Creates an emergency fiche (dashboard "Nouvelle" shortcut, then
/// "Création fiche (Cas d'urgence)") and lands on step 1 of the 7-step form.
Future<void> _newEmergencyFiche(WidgetTester tester) async {
  await tester.tap(
    find.descendant(
      of: find.byType(DeFloatingNavBar),
      matching: find.text('Accueil'),
    ),
  );
  await settle(tester);
  await tester.tap(
    find.descendant(
      of: find.byType(DeShortcutCircles),
      matching: find.text('Nouvelle'),
    ),
  );
  await settle(tester);
  await tester.tap(find.text("Création fiche (Cas d'urgence)"));
  await settle(tester, 30);
}

void main() {
  setUpAll(_loadFonts);

  testWidgets('phone', (tester) async {
    await pumpApp(tester);
    await _shot(tester, 'phone_01_login');
    await signIn(tester);
    await _shot(tester, 'phone_02_dashboard');

    await tester.tap(find.byTooltip('Menu'));
    await settle(tester);
    await _shot(tester, 'phone_02b_drawer');
    await tester.tapAt(const Offset(370, 400));
    await settle(tester);

    await tester.tap(find.text('Affaires').last);
    await settle(tester);
    await _shot(tester, 'phone_03_affaires');

    await tester.tap(find.text('Visite').last);
    await settle(tester);
    await _shot(tester, 'phone_04_fiches');

    await _newEmergencyFiche(tester);
    await _shot(tester, 'phone_05_editor_generales');

    await tester.tap(find.byType(FilledButton).last);
    await settle(tester);
    await _shot(tester, 'phone_06_editor_references');

    await tester.tap(find.text('7. Perspectives'));
    await settle(tester);
    await _shot(tester, 'phone_07_editor_perspectives');
  });

  testWidgets('phone sync + emergency', (tester) async {
    await pumpApp(tester);
    await signIn(tester);
    await tester.tap(find.text('Synchro').last);
    await settle(tester);
    await _shot(tester, 'phone_10_sync');

    await tester.tap(find.text('Accueil').last);
    await settle(tester);
    await tester.tap(find.text('Urgence').first);
    await settle(tester);
    await _shot(tester, 'phone_11_emergency');
  });

  testWidgets('tablet', (tester) async {
    await pumpApp(tester, size: tabletSize);
    await _shot(tester, 'tablet_01_login');
    await signIn(tester);
    await _shot(tester, 'tablet_02_dashboard');

    await tester.tap(find.byTooltip('Menu'));
    await settle(tester);
    await _shot(tester, 'tablet_02b_drawer');
    await tester.tapAt(const Offset(1000, 400));
    await settle(tester);

    await tester.tap(find.text('Affaires').last);
    await settle(tester);
    await tester.tap(find.text('Groupe scolaire 12 classes').last);
    await settle(tester);
    await _shot(tester, 'tablet_03_affaires_split');

    await _newEmergencyFiche(tester);
    await tester.tap(find.text('2. Références'));
    await settle(tester);
    await _shot(tester, 'tablet_04_editor');
  });
}
