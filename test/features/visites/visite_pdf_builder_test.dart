import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:visite_pre_rdex/src/features/visites/data/pdf/visite_pdf_builder.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/entities/visite.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/rules/visite_factory.dart';

Future<VisitePdfAssets> _assets() async {
  Future<pw.Font> font(String name) async => pw.Font.ttf(
        ByteData.sublistView(
          await File('assets/fonts/$name.ttf').readAsBytes(),
        ),
      );
  return VisitePdfAssets(
    regular: await font('URWBookman-Light'),
    bold: await font('URWBookman-Demi'),
    italic: await font('URWBookman-LightItalic'),
    boldItalic: await font('URWBookman-DemiItalic'),
    logo: await File('assets/pdf/ctc_logo.png').readAsBytes(),
  );
}

/// Pages in the PDF (page objects, not the `/Pages` tree node).
int _pageCount(Uint8List bytes) =>
    RegExp(r'/Type\s*/Page[^s]').allMatches(latin1.decode(bytes)).length;

VisiteDraft _sample({int presences = 3, int blocs = 2, String? longText}) {
  final checklist = VisiteFactory.emptyChecklist();
  for (var i = 0; i < checklist.length; i++) {
    checklist[i] = checklist[i].copyWith(
      appreciation: i.isEven ? '1' : '0',
      observations: i < 6 ? 'Néant' : 'Observation $i',
      recueilInformations: 'Recueil $i',
      recommendations: longText ?? 'Recommandation $i',
      elementConcerne: 'Élément $i',
      refLocalisation: 'Bloc A',
    );
  }
  return VisiteDraft(
    localId: 'test',
    createdAt: DateTime(2026, 11, 2),
    updatedAt: DateTime(2026, 11, 2),
    context: const VisiteContext(
      affaireCode: '0101.2026.0042',
      siteCode: '0001',
      affaireTitle: 'Expertise du groupe scolaire 12 classes',
      operationTitle: 'Réalisation de 12 classes',
      clientName: 'APC de Bab Ezzouar',
      structureName: 'CDE ALGER',
      refBrd: '128',
    ),
    header: VisiteHeader(
      dateDebut: DateTime(2026, 11, 2),
      dateFin: DateTime(2026, 11, 2),
      dureeVisite: '02:30',
      latitude: '36.7213',
      longitude: '3.1872',
      distance: '12',
      refLettreCommande: 'LC-2026/117',
      autrePerspectif: longText ?? 'Prévoir une seconde visite.',
      commentaire1: 'Façade nord, fissures en pied de mur.',
    ),
    presences: [
      for (var i = 0; i < presences; i++)
        VisitePresence(
          nomPrenom: 'Personne $i',
          organisme: 'Organisme $i',
          fonction: 'Fonction $i',
          coordonnees: '0550 00 00 0$i',
        ),
    ],
    blocs: [
      for (var i = 0; i < blocs; i++)
        VisiteBloc(
          designation: 'Bloc $i',
          typologie: 'Béton Armé',
          emprise: '250',
          niveauBloc: '3',
          nombreBloc: '1',
        ),
    ],
    checklist: checklist,
  );
}

void main() {
  late VisitePdfAssets assets;

  setUpAll(() async => assets = await _assets());

  test('a standard report has the 4 pages of the form (Word pages 2 to 5)',
      () async {
    final bytes = await buildVisitePdf(
      VisitePdfData(visite: _sample(), chargeAffaire: 'Ingénieur Test'),
      assets,
    );
    expect(bytes.sublist(0, 5), utf8.encode('%PDF-'));
    expect(_pageCount(bytes), 4);

    // Inspection copy for visual review (not an assertion).
    final out = Platform.environment['VISITE_PDF_OUT'];
    if (out != null) await File(out).writeAsBytes(bytes);
  });

  test('long lists and long texts flow onto extra pages without failing',
      () async {
    final bytes = await buildVisitePdf(
      VisitePdfData(
        visite: _sample(
          presences: 40,
          blocs: 60,
          longText: List.filled(400, 'texte').join(' '),
        ),
      ),
      assets,
    );
    expect(_pageCount(bytes), greaterThan(4));
    final out = Platform.environment['VISITE_PDF_OUT_LONG'];
    if (out != null) await File(out).writeAsBytes(bytes);
  });

  test('watermark only on drafts: none at all once validated', () async {
    expect(visitePdfHasWatermark(VisiteStatus.brouillon), isTrue);
    expect(visitePdfHasWatermark(VisiteStatus.rejetee), isTrue);
    expect(visitePdfHasWatermark(VisiteStatus.aValider), isFalse);
    expect(visitePdfHasWatermark(VisiteStatus.approuvee), isFalse);

    // Same content, two statuses: the validated PDF carries no watermark
    // drawing at all, so it is strictly smaller than the draft one.
    final base = _sample();
    final draft = await buildVisitePdf(VisitePdfData(visite: base), assets);
    final validated = await buildVisitePdf(
      VisitePdfData(visite: base.copyWith(status: VisiteStatus.aValider)),
      assets,
    );
    expect(validated.length, lessThan(draft.length));
    final outDraft = Platform.environment['VISITE_PDF_OUT'];
    if (outDraft != null) {
      await File(outDraft.replaceAll('.pdf', '_valide.pdf'))
          .writeAsBytes(validated);
    }
  });

  test('an empty new draft still renders every section', () async {
    final draft = VisiteFactory.newDraft(
      localId: 'empty',
      context: const VisiteContext(affaireCode: 'A', siteCode: 'S'),
      now: DateTime(2026, 11, 2),
    );
    final bytes = await buildVisitePdf(VisitePdfData(visite: draft), assets);
    expect(_pageCount(bytes), 4);
  });
}
