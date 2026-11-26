import 'package:flutter_test/flutter_test.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/entities/visite.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/rules/checklist_catalog.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/rules/creation_decision.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/rules/engineer_completeness.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/rules/surface_calculator.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/rules/visite_factory.dart';

VisiteBloc _bloc(String type, {String? autre, String h = '3'}) => VisiteBloc(
      designation: 'B',
      typologie: 'Béton Armé',
      emprise: '100',
      niveauBloc: h,
      nombreBloc: '2',
      typeBloc: type,
      typeAutreOuvrage: autre,
    );

/// A draft that passes every backend completeness step.
VisiteDraft completeDraft() {
  final rows = VisiteFactory.emptyChecklist();
  for (var i = 0; i < rows.length; i++) {
    rows[i] = const ChecklistAnswer(
      appreciation: '0',
      recueilInformations: 'r',
      recommendations: 'reco',
      observations: 'obs',
      elementConcerne: 'el',
      refLocalisation: 'loc',
    );
  }
  return VisiteDraft(
    localId: 'x',
    context: const VisiteContext(affaireCode: 'A', siteCode: 'S'),
    createdAt: DateTime(2026),
    updatedAt: DateTime(2026),
    header: VisiteHeader(
      dateDebut: DateTime(2026, 11, 2),
      dateFin: DateTime(2026, 11, 2),
      dureeVisite: '01:30',
      latitude: '36.7',
      longitude: '3.1',
      contraintesRencontreesOuiNon: '0',
    ),
    blocs: [_bloc(BlocTypes.batiment)],
    presences: const [
      VisitePresence(
        nomPrenom: 'N',
        organisme: 'O',
        fonction: 'F',
        coordonnees: 'C',
      ),
    ],
    checklist: rows,
  );
}

void main() {
  group('SurfaceCalculator (controller formula, user decision 2026-11-02)', () {
    test('every bloc type, with literal expected values', () {
      // nb 2 × emprise 100 × h 3
      expect(SurfaceCalculator.rowSurface(_bloc(BlocTypes.batiment)), 600);
      expect(
        SurfaceCalculator.rowSurface(
          _bloc(BlocTypes.autreOuvrage, autre: BlocTypes.lineaire),
        ),
        600,
      );
      expect(
        SurfaceCalculator.rowSurface(
          _bloc(BlocTypes.autreOuvrage, autre: BlocTypes.hauteurUniforme),
        ),
        1200, // h / 0.5
      );
      expect(
        SurfaceCalculator.rowSurface(
          _bloc(BlocTypes.autreOuvrage,
              autre: BlocTypes.hauteurVariable, h: '6'),
        ),
        1000, // h / 1.2
      );
      expect(
        SurfaceCalculator.rowSurface(
          _bloc(BlocTypes.autreOuvrage, autre: BlocTypes.reseau),
        ),
        1200, // h / 0.5
      );
      expect(
        SurfaceCalculator.rowSurface(_bloc(BlocTypes.autreOuvrage)),
        0,
        reason: 'unknown type counts 0 like the backend `default => 0`',
      );
    });

    test('rows add up to the total, rounded to 2 decimals', () {
      final blocs = [
        _bloc(BlocTypes.batiment),
        _bloc(BlocTypes.autreOuvrage, autre: BlocTypes.hauteurVariable, h: '1'),
      ];
      // 600 + 2×100×(1/1.2) = 766.666… → 766.67
      expect(SurfaceCalculator.totalSurface(blocs), 766.67);
      expect(SurfaceCalculator.totalNombreBloc(blocs), 4);
    });

    test('decimal comma is accepted and normalized before sending', () {
      expect(SurfaceCalculator.parseNumber('12,5'), 12.5);
      expect(SurfaceCalculator.normalizeNumber(' 1 234,5 '), '1234.5');
      expect(SurfaceCalculator.format(1234.5), '1 234,50');
      expect(SurfaceCalculator.format(1500), '1 500');
    });
  });

  group('EngineerCompleteness mirrors validerIngenieur', () {
    test('a complete draft passes', () {
      expect(EngineerCompleteness.firstMissing(completeDraft()), isNull);
    });

    test('step 2: GPS, dates, duration or an incomplete bloc', () {
      final d = completeDraft();
      expect(
        EngineerCompleteness.firstMissing(
          d.copyWith(header: d.header.copyWith(latitude: ' ')),
        ),
        CompletenessStep.identification,
      );
      expect(
        EngineerCompleteness.firstMissing(
          d.copyWith(blocs: [const VisiteBloc(designation: 'only name')]),
        ),
        CompletenessStep.identification,
      );
      // A row added in the form has no type until the engineer picks one.
      expect(
        EngineerCompleteness.firstMissing(
          d.copyWith(blocs: [d.blocs.first.copyWith(typeBloc: '')]),
        ),
        CompletenessStep.identification,
      );
      expect(
        SurfaceCalculator.rowSurface(d.blocs.first.copyWith(typeBloc: '')),
        0,
      );
    });

    test('step 3: an attendee without contact', () {
      final d = completeDraft();
      expect(
        EngineerCompleteness.firstMissing(
          d.copyWith(presences: const [VisitePresence(nomPrenom: 'N')]),
        ),
        CompletenessStep.presences,
      );
    });

    test('steps 4 to 7 follow the checklist ranges', () {
      final d = completeDraft();
      VisiteDraft without(int index, ChecklistAnswer row) {
        final rows = [...d.checklist]..[index] = row;
        return d.copyWith(checklist: rows);
      }

      expect(
        EngineerCompleteness.firstMissing(
          without(5, d.checklist[5].copyWith(observations: '')),
        ),
        CompletenessStep.contexte,
      );
      expect(
        EngineerCompleteness.firstMissing(
          without(6, d.checklist[6].copyWith(recueilInformations: null)),
        ),
        CompletenessStep.conditions,
      );
      expect(
        EngineerCompleteness.firstMissing(
          without(16, d.checklist[16].copyWith(refLocalisation: null)),
        ),
        CompletenessStep.dangers,
      );
      expect(
        EngineerCompleteness.firstMissing(
          without(20, d.checklist[20].copyWith(recommendations: '')),
        ),
        CompletenessStep.perspectives,
      );
    });

    test("'0' (NON / unchecked) is an answer, unlike blank", () {
      final d = completeDraft();
      expect(d.checklist.every((r) => r.appreciation == '0'), isTrue);
      expect(EngineerCompleteness.firstMissing(d), isNull);
    });

    test('backend step numbers map back to steps', () {
      expect(CompletenessStep.fromBackend(6), CompletenessStep.dangers);
      expect(CompletenessStep.fromBackend('3'), CompletenessStep.presences);
      expect(CompletenessStep.fromBackend(1), isNull);
    });
  });

  group('CreationDecision (store rules)', () {
    test('no report → first visit', () {
      expect(
        CreationDecision.decide(const VisiteExistence(exists: false)),
        CreationKind.premiereVisite,
      );
    });

    test('report + unfavourable central opinion → new version', () {
      expect(
        CreationDecision.decide(
          const VisiteExistence(exists: true, avisCentral: 'Défavorable'),
        ),
        CreationKind.nouvelleVersion,
      );
    });

    test('report + any other opinion (or none) → refused', () {
      for (final avis in [null, 'Favorable', 'Réservé']) {
        expect(
          CreationDecision.decide(
            VisiteExistence(exists: true, avisCentral: avis),
          ),
          CreationKind.bloquee,
        );
      }
    });
  });

  test('a new draft has the 21 positional rows, section 2° unchecked', () {
    final draft = VisiteFactory.newDraft(
      localId: 'l',
      context: const VisiteContext(affaireCode: 'A', siteCode: 'S'),
      now: DateTime(2026, 11, 2, 15, 30),
      prefill: const VisitePrefill(
        blocs: [VisiteBloc(designation: 'BRD')],
        clientName: 'Client',
      ),
    );
    expect(draft.checklist, hasLength(ChecklistCatalog.length));
    expect(
      [for (var i = 6; i <= 11; i++) draft.checklist[i].appreciation],
      everyElement('0'),
    );
    expect(draft.checklist[0].appreciation, isNull);
    expect(draft.blocs.single.designation, 'BRD');
    expect(draft.context.clientName, 'Client');
    expect(draft.header.dateDebut, DateTime(2026, 11, 2));
    expect(draft.syncState, VisiteSyncState.localOnly);
  });
}
