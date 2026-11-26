import 'package:flutter/material.dart';
import 'package:visite_pre_rdex/src/design_system/design_system.dart';
import 'package:visite_pre_rdex/src/features/affaires/presentation/screens/affaires_screen.dart';
import 'package:visite_pre_rdex/src/features/dashboard/presentation/dashboard_screen.dart';
import 'package:visite_pre_rdex/src/features/visites/presentation/screens/new_visite_screen.dart';
import 'package:visite_pre_rdex/src/features/visites/presentation/screens/visite_editor_screen.dart';
import 'package:visite_pre_rdex/src/features/visites/presentation/screens/visites_screen.dart';
import 'package:visite_pre_rdex/src/features/profile/presentation/account_drawer.dart';
import 'package:visite_pre_rdex/src/features/synchronization/presentation/sync_screen.dart';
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
      expect(find.byType(DeFloatingNavBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.byType(SyncIndicator), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('selected tab always matches the displayed page', (
      tester,
    ) async {
      await pumpApp(tester);
      await signIn(tester);
      final expectedScreen = {
        'Affaires': AffairesScreen,
        'Visite': VisitesScreen,
        'Synchro': SyncScreen,
        'Accueil': DashboardScreen,
      };
      // Bar slots: Accueil 0, Affaires 1, Fiches 2 (accent circle), Synchro 3.
      for (final (i, tab) in [
        (0, 'Accueil'),
        (1, 'Affaires'),
        (2, 'Visite'),
        (3, 'Synchro'),
      ].reversed) {
        await tester.tap(
          find.descendant(
            of: find.byType(DeFloatingNavBar),
            matching: find.text(tab),
          ),
        );
        await settle(tester);
        final bar = tester.widget<DeFloatingNavBar>(
          find.byType(DeFloatingNavBar),
        );
        expect(bar.selectedIndex, i, reason: tab);
        expect(find.byType(expectedScreen[tab]!), findsOneWidget, reason: tab);
      }
    });

    testWidgets('bar has 4 destinations, Fiches as the accent circle', (
      tester,
    ) async {
      await pumpApp(tester);
      await signIn(tester);
      final bar = tester.widget<DeFloatingNavBar>(
        find.byType(DeFloatingNavBar),
      );
      expect(
        bar.items.map((i) => i.label),
        ['Accueil', 'Affaires', 'Visite', 'Synchro'],
      );
      expect(
        bar.items.map((i) => i.emphasized),
        [false, false, true, false],
      );
    });

    testWidgets(
        'dashboard shortcut opens the affair selection, emergency first', (
      tester,
    ) async {
      await pumpApp(tester);
      await signIn(tester);
      await tester.tap(
        find.descendant(
          of: find.byType(DeShortcutCircles),
          matching: find.text('Nouvelle'),
        ),
      );
      await settle(tester);
      expect(find.byType(NewVisiteScreen), findsOneWidget);
      final emergency = tester.getTopLeft(
        find.text('Création fiche (Cas d\'urgence)'),
      );
      final firstAffair = tester.getTopLeft(find.byType(ActionChip).first);
      expect(emergency.dy, lessThan(firstAffair.dy), reason: 'on top');
      expect(tester.takeException(), isNull);
    });

    testWidgets('dashboard shows Dima-style statistic cards from real data', (
      tester,
    ) async {
      await pumpApp(tester);
      await signIn(tester);
      expect(find.byType(DeStatGrid), findsOneWidget);
      expect(find.byType(DeShortcutCircles), findsOneWidget);
      // Visits database starts empty in demo mode; 6 demo affairs.
      expect(find.bySemanticsLabel(RegExp(r'^Fiches brouillon: 0,')),
          findsOneWidget);
      expect(find.bySemanticsLabel(RegExp(r'^Affaires affectées: 6,')),
          findsOneWidget);
    });

    testWidgets('drawer shows the session account information', (
      tester,
    ) async {
      await pumpApp(tester);
      await signIn(tester);
      await tester.tap(find.byTooltip('Menu'));
      await settle(tester);

      final drawer = find.byType(AccountDrawer);
      expect(drawer, findsOneWidget);
      Finder inDrawer(String text) =>
          find.descendant(of: drawer, matching: find.text(text));
      // Values come from the (demo) session, not from hard-coded UI text.
      expect(inDrawer('Ingénieur Démo'), findsOneWidget);
      expect(inDrawer('Agence démo'), findsOneWidget);
      expect(inDrawer('Direction régionale (démo)'), findsOneWidget);
      expect(inDrawer('012345'), findsWidgets);
      expect(inDrawer('Se déconnecter'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Tapping outside closes it.
      await tester.tapAt(const Offset(370, 400));
      await settle(tester);
      expect(find.byType(AccountDrawer), findsNothing);
    });

    testWidgets('logout from the drawer returns to the login screen', (
      tester,
    ) async {
      await pumpApp(tester);
      await signIn(tester);
      await tester.tap(find.byTooltip('Menu'));
      await settle(tester);
      await tester.tap(find.text('Se déconnecter'));
      await settle(tester);
      // Confirmation dialog (warns about unsynced fiches).
      await tester.tap(find.widgetWithText(FilledButton, 'Se déconnecter'));
      await settle(tester);
      expect(find.text('Connexion'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('every tab renders without overflow', (tester) async {
      await pumpApp(tester);
      await signIn(tester);
      for (final tab in ['Affaires', 'Visite', 'Synchro', 'Accueil']) {
        await tester.tap(find.text(tab).last);
        await settle(tester);
        expect(tester.takeException(), isNull, reason: 'tab $tab');
      }
    });

    Future<void> openEmergencyFiche(WidgetTester tester) async {
      await tester.tap(
        find.descendant(
          of: find.byType(DeShortcutCircles),
          matching: find.text('Nouvelle'),
        ),
      );
      await settle(tester);
      await tester.tap(find.text('Création fiche (Cas d\'urgence)'));
      await settle(tester, 30);
    }

    testWidgets('an emergency fiche opens the 7-step form', (tester) async {
      await pumpApp(tester);
      await signIn(tester);
      await openEmergencyFiche(tester);
      expect(find.byType(VisiteEditorScreen), findsOneWidget);
      expect(find.textContaining('URG-'), findsWidgets);
      expect(find.text('1. Informations générales'), findsOneWidget);
      expect(find.text('Enregistrer'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('bottom action bars never squeeze the page body', (
      tester,
    ) async {
      // Regression: a Center in DeBottomActionBar took the full height.
      await pumpApp(tester);
      await signIn(tester);
      await openEmergencyFiche(tester);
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
    // Galaxy Tab S7 FE: ~800×1280 dp portrait, ~1280×800 landscape; Samsung
    // devices often ship with an enlarged system font.
    for (final (size, scale) in [
      (const Size(800, 1280), 1.15),
      (const Size(800, 1280), 1.3),
      (tabletSize, 1.3),
    ]) {
      testWidgets(
        'no overflow on any tab: ${size.width.toInt()}×'
        '${size.height.toInt()} text ×$scale',
        (tester) async {
          await pumpApp(tester, size: size, textScale: scale);
          await signIn(tester);
          expect(tester.takeException(), isNull, reason: 'dashboard');
          for (final tab in ['Affaires', 'Visite', 'Synchro', 'Accueil']) {
            await tester.tap(
              find.descendant(
                of: find.byType(DeFloatingNavBar),
                matching: find.text(tab),
              ),
            );
            await settle(tester);
            expect(tester.takeException(), isNull, reason: tab);
          }
        },
      );
    }

    testWidgets('uses the same Dima-style bottom bar (no rail)', (
      tester,
    ) async {
      await pumpApp(tester, size: tabletSize);
      await signIn(tester);
      expect(find.byType(DeFloatingNavBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.byType(DeMenuToggle), findsOneWidget);
      expect(tester.takeException(), isNull);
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
