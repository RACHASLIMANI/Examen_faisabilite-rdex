import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:visite_pre_rdex/src/design_system/design_system.dart';
import 'package:visite_pre_rdex/src/features/visites/presentation/screens/new_visite_screen.dart';
import 'package:visite_pre_rdex/src/features/visites/presentation/screens/visite_detail_screen.dart';
import 'package:visite_pre_rdex/src/features/visites/presentation/screens/visite_editor_screen.dart';
import 'package:visite_pre_rdex/src/features/visites/presentation/screens/visites_screen.dart';
import 'package:visite_pre_rdex/src/routing/app_routes.dart';

import '../../helpers/pump_app.dart';

/// End-to-end UI flow on the demo graph (in-memory server simulation):
/// list → new visit (affair, site, creation rule) → editor (7 steps) →
/// detail → engineer validation refused while incomplete.
void main() {
  Future<void> go(WidgetTester tester, String location) async {
    GoRouter.of(tester.element(find.byType(Scaffold).first)).push(location);
    await settle(tester);
  }

  testWidgets('create a visit and walk every editor step on a phone', (
    tester,
  ) async {
    await pumpApp(tester);
    await signIn(tester);

    await go(tester, AppRoutes.visites);
    expect(find.byType(VisitesScreen), findsOneWidget);
    expect(tester.takeException(), isNull);

    await go(tester, AppRoutes.visiteNew);
    expect(find.byType(NewVisiteScreen), findsOneWidget);
    // First site of the first demo affair.
    await tester.tap(find.byType(ActionChip).first);
    await settle(tester);
    expect(
      find.text('Première visite pour cette affaire et ce site.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Commencer la visite'));
    await settle(tester, 30);

    expect(find.byType(VisiteEditorScreen), findsOneWidget);

    // 7 steps: 6 "Suivant" lead to the last one ("Perspectives").
    for (var step = 0; step < 6; step++) {
      expect(tester.takeException(), isNull, reason: 'step $step overflow');
      await tester.tap(find.byType(FilledButton).last);
      await settle(tester);
      if (step == 0) {
        // Step 2 "Références": GPS, dates, durée, contraintes, then the blocs
        // (bloc prefilled from the demo BRD, further down the page).
        // Required OUI/NON question: its label carries the " *" marker.
        expect(find.text('Contraintes rencontrées *'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('Bloc A (démo)'),
          300,
          scrollable: find
              .descendant(
                of: find.byType(DePageBody),
                matching: find.byType(Scrollable),
              )
              .first,
        );
        expect(find.text('Bloc A (démo)'), findsOneWidget);
      }
    }
    expect(find.text('Terminer'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Terminer'));
    await settle(tester, 30);

    // Back on the new-visit route's replacement: open the local draft.
    await go(tester, AppRoutes.visites);
    // Fiches lists only the reports created by the engineer.
    expect(find.text('Visites préliminaires du serveur'.toUpperCase()),
        findsNothing);
    // A draft carries no "Non envoyée" tag (implied): open it by its status.
    expect(find.text('Non envoyée'), findsNothing);
    await tester.tap(find.text('Brouillon').first);
    await settle(tester);
    expect(find.byType(VisiteDetailScreen), findsOneWidget);

    // Incomplete (no GPS, no checklist answers): refused locally.
    await tester.ensureVisible(find.text('Valider'));
    await tester.tap(find.text('Valider'));
    await settle(tester);
    await tester.tap(find.text('Oui'));
    await settle(tester, 30);
    expect(find.byType(VisiteEditorScreen), findsOneWidget);
    expect(find.text('Obligatoire pour la validation'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
