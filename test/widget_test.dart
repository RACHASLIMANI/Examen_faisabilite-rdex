import 'package:flutter/material.dart';
import 'package:visite_pre_rdex/src/design_system/design_system.dart';
import 'package:visite_pre_rdex/src/features/affaires/presentation/screens/affaires_screen.dart';
import 'package:visite_pre_rdex/src/features/fiches/presentation/screens/fiches_screen.dart';
import 'package:visite_pre_rdex/src/routing/app_shell.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/pump_app.dart';

void main() {
  testWidgets('signed-out users land on the login screen', (tester) async {
    await pumpApp(tester);
    expect(find.text('Connexion'), findsOneWidget);
    expect(find.text('DÉMO'), findsOneWidget);
    expect(find.text('DEV'), findsOneWidget, reason: 'non-prod flavor tag');
  });

  testWidgets('login validates required fields', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byType(FilledButton));
    await tester.pump();
    expect(find.text('Le matricule est obligatoire'), findsOneWidget);
    expect(find.text('Le mot de passe est obligatoire'), findsOneWidget);
  });

  group('phone (390×844)', () {
    testWidgets('sign in shows the dashboard with a bottom bar', (
      tester,
    ) async {
      await pumpApp(tester);
      await signIn(tester);
      expect(find.text('Bonjour, Ingénieur Démo'), findsOneWidget);
      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.byType(SyncIndicator), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('every tab renders without overflow', (tester) async {
      await pumpApp(tester);
      await signIn(tester);
      for (final tab in ['Affaires', 'Fiches', 'Synchro', 'Accueil']) {
        await tester.tap(find.text(tab).last);
        await settle(tester);
        expect(tester.takeException(), isNull, reason: 'tab $tab');
      }
    });

    testWidgets('opening a draft shows the test-form warning', (tester) async {
      await pumpApp(tester);
      await signIn(tester);
      await tester.tap(find.text('Fiches').last);
      await settle(tester);
      await tester.tap(
        find.descendant(
          of: find.byType(FichesScreen),
          matching: find.textContaining('DE-L-0001'),
        ),
      );
      await settle(tester);
      await tester.tap(find.text('Continuer la saisie'));
      await settle(tester);
      expect(find.text('Formulaire de test — non officiel'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('bottom action bars never squeeze the page body', (
      tester,
    ) async {
      // Regression: a Center in DeBottomActionBar took the full height.
      await pumpApp(tester);
      await signIn(tester);
      await tester.tap(find.text('Fiches').last);
      await settle(tester);
      await tester.tap(
        find.descendant(
          of: find.byType(FichesScreen),
          matching: find.textContaining('DE-L-0001'),
        ),
      );
      await settle(tester);
      final body = tester.getSize(find.byType(DePageBody));
      expect(body.height, greaterThan(400));
    });

    testWidgets('large text (×1.3) does not overflow the dashboard', (
      tester,
    ) async {
      await pumpApp(tester, textScale: 1.3);
      await signIn(tester);
      expect(tester.takeException(), isNull);
    });
  });

  group('tablet (1280×800)', () {
    testWidgets('uses an extended navigation rail', (tester) async {
      await pumpApp(tester, size: tabletSize);
      await signIn(tester);
      final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
      expect(rail.extended, isTrue);
      expect(find.byType(NavigationBar), findsNothing);
    });

    testWidgets('affaires use a list/detail split', (tester) async {
      await pumpApp(tester, size: tabletSize);
      await signIn(tester);
      await tester.tap(find.text('Affaires').last);
      await settle(tester);
      expect(find.text('Sélectionnez une affaire'), findsOneWidget);
      await tester.tap(
        find.descendant(
          of: find.byType(AffaireCard),
          matching: find.text('Groupe scolaire 12 classes'),
        ),
      );
      await settle(tester);
      expect(
        find.text('Bloc pédagogique A — adresse fictive'),
        findsOneWidget,
        reason: 'detail pane shows the selected affair sites',
      );
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('Arabic renders right-to-left', (tester) async {
    await pumpApp(tester, locale: const Locale('ar'));
    expect(
      Directionality.of(tester.element(find.byType(Scaffold).first)),
      TextDirection.rtl,
    );
    await signIn(tester);
    expect(find.text('الملفات'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
