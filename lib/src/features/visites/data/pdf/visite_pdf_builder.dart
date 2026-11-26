import 'dart:math' as math;
import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../domain/entities/visite.dart';
import '../../domain/rules/checklist_catalog.dart';
import '../../domain/rules/surface_calculator.dart';
import '../../domain/rules/visite_factory.dart';

/// Fonts and images of the report (loaded by `VisitePdfAssets.load`).
class VisitePdfAssets {
  const VisitePdfAssets({
    required this.regular,
    required this.bold,
    required this.italic,
    required this.boldItalic,
    required this.logo,
  });

  final pw.Font regular;
  final pw.Font bold;
  final pw.Font italic;
  final pw.Font boldItalic;

  /// CTC round logo (cropped from the form header exactly like Word does).
  final Uint8List logo;
}

/// Everything printed on the report.
class VisitePdfData {
  const VisitePdfData({
    required this.visite,
    this.chargeAffaire,
    this.photo1,
    this.photo2,
  });

  final VisiteDraft visite;

  /// "Chargé(s) d'Affaire" — the backend prints the affair's chargé; the
  /// app prints the engineer who wrote the report when it is unknown.
  final String? chargeAffaire;
  final Uint8List? photo1;
  final Uint8List? photo2;
}

/// Builds the "Compte rendu de la visite d'examen de la faisabilité de la
/// mission DEX" (form F5-P1-DEX-3) as a PDF.
///
/// The document reproduces pages 2 to 5 of the official Word form (its
/// page 1, the document-control sheet, is intentionally not part of the
/// report), which is also what the backend template
/// `visite-preliminaire-v2.blade.php` prints. Dimensions are measured on
/// the Word rendering: A4, 533 pt content width, left margin 35.45 pt.
/// Tables grow with their content and break between rows; page numbers
/// ("Page : x sur N") are computed.
Future<Uint8List> buildVisitePdf(
  VisitePdfData data,
  VisitePdfAssets assets,
) async {
  final doc = pw.Document(
    title: 'Compte rendu - ${data.visite.context.affaireCode}',
    author: 'CTC',
    theme: pw.ThemeData.withFont(
      base: assets.regular,
      bold: assets.bold,
      italic: assets.italic,
      boldItalic: assets.boldItalic,
    ),
  );
  final r = _Report(data, assets);
  for (final page in r.pages()) {
    doc.addPage(page);
  }
  return doc.save();
}

/// Whether the report PDF carries the "BROUILLON" watermark: only while the
/// report is a draft (not validated by the engineer) or was sent back by the
/// director. A validated report ("Validée", approved or not) has none.
bool visitePdfHasWatermark(VisiteStatus status) =>
    status == VisiteStatus.brouillon || status == VisiteStatus.rejetee;

// Colours of the form (Word theme values).
const _navy = PdfColor.fromInt(0xFF002060);
const _lightBlue = PdfColor.fromInt(0xFFDBE5F1);
const _headerBlue = PdfColor.fromInt(0xFF4F81BD);
const _grey = PdfColor.fromInt(0xFF7F7F7F);
const _lightGrey = PdfColor.fromInt(0xFFA6A6A6);
const _boxGrey = PdfColor.fromInt(0xFFBEBEBE);
const _photoFill = PdfColor.fromInt(0xFFE9EFF9);
const _highlight = PdfColor.fromInt(0xFFD2D2D2);

/// Very light grey of the draft watermark (discreet, readable).
const _watermarkGrey = PdfColor.fromInt(0xFFE3E3E3);

const double _width = 533;
const double _line = 0.75;
const _side = pw.BorderSide(width: _line);

/// One cell of a stacked table row.
class _C {
  const _C(
    this.width,
    this.child, {
    this.fill,
    this.align = pw.Alignment.centerLeft,
  });

  final double width;
  final pw.Widget child;
  final PdfColor? fill;
  final pw.Alignment align;
}

class _Report {
  _Report(this.data, this.assets) : v = data.visite;

  final VisitePdfData data;
  final VisitePdfAssets assets;
  final VisiteDraft v;

  late final List<ChecklistAnswer> rows =
      VisiteFactory.normalizeChecklist(v.checklist);
  late final pw.MemoryImage logo = pw.MemoryImage(assets.logo);

  // ----------------------------------------------------------- page setup

  List<pw.Page> pages() => [
        _page([..._identification(), ..._presences(), ..._section1()]),
        _page([
          pw.SizedBox(height: 36),
          ..._section2(),
          pw.SizedBox(height: 7),
          ..._section3(),
          pw.SizedBox(height: 7),
          ..._section4(),
        ]),
        _page([..._photos(), ..._section5(), ..._signatures(), _notes()]),
        _page(_annex()),
      ];

  pw.MultiPage _page(List<pw.Widget> children) => pw.MultiPage(
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a4.copyWith(
            marginLeft: 35.45,
            marginRight: PdfPageFormat.a4.width - 35.45 - _width,
            marginTop: 14.2,
            marginBottom: 14.2,
          ),
          // Background: the form is drawn over it, so it never hides text.
          buildBackground: isDraft ? _watermark : null,
        ),
        header: _header,
        build: (_) => children,
      );

  /// Affair reference; an emergency report shows its temporary reference
  /// (alone until linked, then next to the real affair code).
  String get _affaireRef {
    final urgence = v.urgenceRef;
    final code = v.context.affaireCode;
    if (urgence == null || urgence == code) return code;
    return '$code ($urgence)';
  }

  /// Whether the report is still a draft for the PDF: not validated by the
  /// engineer (`brouillon`), or sent back by the director (`rejetee`).
  bool get isDraft => visitePdfHasWatermark(v.status);

  /// "BROUILLON" in very light grey, diagonal, on every page of a draft.
  /// Only installed as page background for drafts: a validated report has
  /// no watermark widget at all (not a transparent one).
  pw.Widget _watermark(pw.Context context) {
    return pw.FullPage(
      ignoreMargins: true,
      child: pw.Center(
        child: pw.Transform.rotate(
          angle: 40 * math.pi / 180,
          child: pw.Text(
            'BROUILLON',
            softWrap: false,
            style: pw.TextStyle(
              font: assets.bold,
              fontSize: 76,
              letterSpacing: 8,
              color: _watermarkGrey,
            ),
          ),
        ),
      ),
    );
  }

  pw.Widget _header(pw.Context context) {
    pw.Widget right(String label, String value, {bool strong = false}) =>
        pw.Container(
          padding: const pw.EdgeInsets.symmetric(horizontal: 4),
          alignment: pw.Alignment.centerLeft,
          child: pw.RichText(
            text: pw.TextSpan(
              style: const pw.TextStyle(fontSize: 8.8),
              children: [
                pw.TextSpan(text: label),
                pw.TextSpan(
                  text: value,
                  style: strong ? pw.TextStyle(font: assets.bold) : null,
                ),
              ],
            ),
          ),
        );
    const rightRows = [25.0, 24.5, 18.7, 18.2];
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 3),
      child: pw.Table(
        border: pw.TableBorder.all(width: _line),
        columnWidths: const {
          0: pw.FixedColumnWidth(113.8),
          1: pw.FixedColumnWidth(270.1),
          2: pw.FixedColumnWidth(149.1),
        },
        children: [
          pw.TableRow(
            verticalAlignment: pw.TableCellVerticalAlignment.full,
            children: [
              pw.Center(
                child: pw.Image(logo, width: 56, height: 55),
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.stretch,
                children: [
                  pw.Container(
                    height: rightRows[0],
                    color: _lightBlue,
                    alignment: pw.Alignment.center,
                    child: pw.Text(
                      "FORMULAIRE D'ENREGISTREMENT",
                      style: const pw.TextStyle(
                        fontSize: 10,
                        color: _headerBlue,
                      ),
                    ),
                  ),
                  pw.Container(height: _line, color: PdfColors.black),
                  pw.Container(
                    height: rightRows[1] + rightRows[2] + rightRows[3] - _line,
                    alignment: pw.Alignment.center,
                    padding: const pw.EdgeInsets.symmetric(horizontal: 4),
                    child: pw.Text(
                      "COMPTE RENDU DE LA VISITE\nD'EXAMEN DE LA FAISABILITE\n"
                      'DE LA MISSION DEX',
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(
                        font: assets.bold,
                        fontSize: 13.5,
                        color: _navy,
                        letterSpacing: 0.8,
                        lineSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.stretch,
                children: [
                  pw.SizedBox(
                    height: rightRows[0],
                    child: right('PROCESSUS : DEX', ''),
                  ),
                  _hLine(),
                  pw.SizedBox(
                    height: rightRows[1] - _line,
                    child: right('Référence : F5-P1-DEX-3', ''),
                  ),
                  _hLine(),
                  pw.SizedBox(
                    height: rightRows[2] - _line,
                    child: right("Date d'Application : 02.11.2025", ''),
                  ),
                  _hLine(),
                  pw.SizedBox(
                    height: rightRows[3] - _line,
                    child: right(
                      'Page : ',
                      '${context.pageNumber} sur ${context.pagesCount}',
                      strong: true,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  pw.Widget _hLine() => pw.Container(height: _line, color: PdfColors.black);

  // -------------------------------------------------------------- helpers

  pw.TextStyle get _label => pw.TextStyle(font: assets.bold, fontSize: 10.5);
  pw.TextStyle get _value => const pw.TextStyle(fontSize: 10);
  pw.TextStyle get _body => const pw.TextStyle(fontSize: 10.5);
  pw.TextStyle get _th => pw.TextStyle(font: assets.bold, fontSize: 10.5);

  pw.Widget _t(String? text, {pw.TextStyle? style, pw.TextAlign? align}) =>
      pw.Text(text ?? '', style: style ?? _value, textAlign: align);

  /// A row of a stacked table: left/right/bottom borders always, top border
  /// only for the first row of a block.
  pw.Widget _row(
    List<_C> cells, {
    bool top = false,
    double minHeight = 0,
    pw.EdgeInsets padding =
        const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 2.5),
  }) {
    return pw.Table(
      border: pw.TableBorder(
        left: _side,
        right: _side,
        bottom: _side,
        top: top ? _side : pw.BorderSide.none,
        verticalInside: _side,
      ),
      columnWidths: {
        for (var i = 0; i < cells.length; i++)
          i: pw.FixedColumnWidth(cells[i].width),
      },
      children: [
        pw.TableRow(
          verticalAlignment: pw.TableCellVerticalAlignment.full,
          children: [
            for (final c in cells)
              pw.Container(
                color: c.fill,
                padding: padding,
                constraints: pw.BoxConstraints(minHeight: minHeight),
                alignment: c.align,
                child: c.child,
              ),
          ],
        ),
      ],
    );
  }

  /// Navy section bar with white bold title.
  pw.Widget _bar(String title, {bool top = true, double size = 11.5}) =>
      pw.Container(
        width: _width,
        padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 2.5),
        decoration: pw.BoxDecoration(
          color: _navy,
          border: pw.Border(
            left: _side,
            right: _side,
            bottom: _side,
            top: top ? _side : pw.BorderSide.none,
          ),
        ),
        alignment: pw.Alignment.center,
        child: pw.Text(
          title,
          textAlign: pw.TextAlign.center,
          style: pw.TextStyle(
            font: assets.bold,
            fontSize: size,
            color: PdfColors.white,
            letterSpacing: 0.9,
          ),
        ),
      );

  pw.Widget _checkbox(bool checked) => pw.Container(
        width: 8,
        height: 8,
        margin: const pw.EdgeInsets.only(right: 4, top: 1.5),
        decoration: pw.BoxDecoration(border: pw.Border.all(width: 0.8)),
        child: checked
            ? pw.CustomPaint(
                size: const PdfPoint(8, 8),
                painter: (canvas, size) => canvas
                  ..setStrokeColor(PdfColors.black)
                  ..setLineWidth(0.9)
                  ..moveTo(1.2, 1.2)
                  ..lineTo(size.x - 1.2, size.y - 1.2)
                  ..moveTo(1.2, size.y - 1.2)
                  ..lineTo(size.x - 1.2, 1.2)
                  ..strokePath(),
              )
            : null,
      );

  static String _ouiNon(String? appreciation) => switch (appreciation) {
        null || '' => '',
        '1' => 'OUI',
        _ => 'NON',
      };

  static String _date(DateTime? d) => d == null
      ? 'JJ/MM/AAAA'
      : '${d.day.toString().padLeft(2, '0')}/'
          '${d.month.toString().padLeft(2, '0')}/${d.year}';

  /// Server timestamps `d/m/Y H:i:s` or ISO → `d/m/Y`.
  static String _serverDate(String? value) {
    if (value == null || value.isEmpty) return 'JJ/MM/AAAA';
    final iso = DateTime.tryParse(value);
    if (iso != null) return _date(iso);
    return value.split(' ').first;
  }

  /// "02:30" → "02 hrs 30 min" (backend `imprimer`).
  static String _duree(String? value) {
    if (value == null || !value.contains(':')) return '.......  hrs';
    final parts = value.split(':');
    return '${parts[0]} hrs ${parts[1]} min';
  }

  /// Removes HTML a web client may have stored in the comments (the
  /// backend template prints them unescaped; the app prints text only).
  static String _plain(String text) => text
      .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
      .replaceAll(RegExp(r'</p>', caseSensitive: false), '\n')
      .replaceAll(RegExp('<[^>]+>'), '')
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&amp;', '&')
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll('&#39;', "'")
      .replaceAll('&quot;', '"')
      .trim();

  /// Splits a long text into chunks so no single table row is taller than
  /// a page (a row cannot break across pages).
  static List<String> _chunks(String? text, [int max = 900]) {
    final value = (text ?? '').trim();
    if (value.length <= max) return [value];
    final chunks = <String>[];
    var rest = value;
    while (rest.length > max) {
      var cut = rest.lastIndexOf(' ', max);
      if (cut < max ~/ 2) cut = max;
      chunks.add(rest.substring(0, cut).trim());
      rest = rest.substring(cut).trim();
    }
    if (rest.isNotEmpty) chunks.add(rest);
    return chunks;
  }

  // -------------------------------------------------------- page 1 (Word 2)

  List<pw.Widget> _identification() {
    final c = v.context;
    final h = v.header;
    final structure = (c.structureName ?? '').replaceAll('CDE', '').trim();
    const w = [112.0, 127.2, 141.6, 152.2];
    const inner = _width - 112;

    pw.Widget pair(String label, String? value) => pw.RichText(
          text: pw.TextSpan(
            children: [
              pw.TextSpan(text: label, style: _label),
              pw.TextSpan(text: value ?? '', style: _value),
            ],
          ),
        );

    pw.Widget checkLabel(String label, bool checked) => pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            _checkbox(checked),
            pw.Expanded(child: _t(label, style: _label)),
          ],
        );

    // Inner rows of the "Références de la visite" block.
    pw.Widget innerRow(List<_C> cells, {bool top = true}) => pw.Table(
          border: pw.TableBorder(
            top: top ? _side : pw.BorderSide.none,
            verticalInside: _side,
          ),
          columnWidths: {
            for (var i = 0; i < cells.length; i++)
              i: pw.FixedColumnWidth(cells[i].width),
          },
          children: [
            pw.TableRow(
              verticalAlignment: pw.TableCellVerticalAlignment.full,
              children: [
                for (final cell in cells)
                  pw.Container(
                    padding: const pw.EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2.5,
                    ),
                    alignment: cell.align,
                    child: cell.child,
                  ),
              ],
            ),
          ],
        );

    pw.Widget xy(String axis, String? value) => pw.Row(
          children: [
            pw.Container(
              width: 21.1,
              alignment: pw.Alignment.center,
              child: _t(axis, style: _label),
            ),
            pw.Container(width: _line, height: 13, color: PdfColors.black),
            pw.Expanded(
              child: pw.Padding(
                padding: const pw.EdgeInsets.only(left: 4),
                child: _t(
                  (value ?? '').isEmpty ? '...........................' : value,
                  style: _label,
                ),
              ),
            ),
          ],
        );

    final references = pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.stretch,
      children: [
        innerRow(top: false, [
          _C(127.2, _t('Coordonnées GPS', style: _label)),
          _C(
            141.6,
            pw.Column(
              children: [
                xy('X', h.latitude),
                pw.Container(height: _line, color: PdfColors.black),
                xy('Y', h.longitude),
              ],
            ),
            align: pw.Alignment.center,
          ),
          _C(57.1, _t('Distance du CDE', style: _label)),
          _C(
            95.1,
            _t(
              '${(h.distance ?? '').isEmpty ? '........' : h.distance} km',
              style: _label,
            ),
            align: pw.Alignment.center,
          ),
        ]),
        innerRow([
          _C(
              92.2,
              _t('Dates de la Visite',
                  style: _label, align: pw.TextAlign.center),
              align: pw.Alignment.center),
          _C(
            113.7,
            pw.Column(
              children: [
                pw.Row(children: [
                  pw.SizedBox(width: 38, child: _t('Début', style: _label)),
                  _t(_date(h.dateDebut), style: _label),
                ]),
                pw.SizedBox(height: 4),
                pw.Row(children: [
                  pw.SizedBox(width: 38, child: _t('Fin', style: _label)),
                  _t(_date(h.dateFin), style: _label),
                ]),
              ],
            ),
          ),
          _C(120, _t('Durée de la Visite :', style: _label)),
          _C(95.1, _t(_duree(h.dureeVisite), style: _label),
              align: pw.Alignment.center),
        ]),
        innerRow([
          _C(92.2, _t('Réf. Site', style: _label)),
          _C(inner - 92.2, _t(c.siteCode)),
        ]),
        innerRow([
          _C(92.2, _t('Nbre Blocs', style: _label)),
          _C(
            inner - 92.2,
            _t(v.blocs.isEmpty
                ? ''
                : '${SurfaceCalculator.totalNombreBloc(v.blocs)}'),
          ),
        ]),
        innerRow([
          _C(92.2,
              _t("Désignation de l'Ouvrage / Bloc / Terrasse", style: _label)),
          _C(inner - 92.2, _t(SurfaceCalculator.designations(v.blocs))),
        ]),
        innerRow([
          _C(92.2,
              _t('Surface Totale Construite Calculée [m²]', style: _label)),
          _C(
            inner - 92.2,
            _t(v.blocs.isEmpty
                ? ''
                : SurfaceCalculator.format(
                    SurfaceCalculator.totalSurface(v.blocs),
                  )),
          ),
        ]),
      ],
    );

    return [
      _row(top: true, minHeight: 24, [
        _C(w[0], _t('Structure', style: _label)),
        _C(w[1], pair('CDE ', structure)),
        _C(w[2], _t("Chargé(s) d'Affaire", style: _label)),
        _C(w[3], _t(data.chargeAffaire)),
      ]),
      _row(minHeight: 24, [
        _C(w[0], _t('Raison Sociale / Désignation Client', style: _label)),
        _C(w[1], _t(c.clientName)),
        _C(
          w[2],
          checkLabel(
            'Réf. Lettre de Commande',
            h.refLettreCommande.trim().isNotEmpty,
          ),
        ),
        _C(w[3], _t(h.refLettreCommande)),
      ]),
      _row(minHeight: 24, [
        _C(w[0], _t('Réf. Affaire', style: _label)),
        _C(w[1], _t(_affaireRef, style: _label)),
        _C(w[2], checkLabel('Réf. BRD', (c.refBrd ?? '').isNotEmpty)),
        _C(w[3], _t(c.refBrd)),
      ]),
      _row(minHeight: 24, [
        _C(w[0], _t("Intitulé de l'Affaire", style: _label)),
        _C(_width - w[0], _t(c.affaireTitle)),
      ]),
      _row(minHeight: 24, [
        _C(w[0], _t("Intitulé de l'Opération", style: _label)),
        _C(_width - w[0], _t(c.operationTitle)),
      ]),
      _row(padding: pw.EdgeInsets.zero, [
        _C(
          w[0],
          pw.Padding(
            padding: const pw.EdgeInsets.all(4),
            child: _t(
              "Références de la Visite d'Examen de la Faisabilité de la "
              'Mission DEX',
              style: _label,
            ),
          ),
        ),
        _C(inner, references, align: pw.Alignment.topLeft),
      ]),
    ];
  }

  List<pw.Widget> _presences() {
    const w = [169.0, 107.5, 134.4, 122.1];
    final people = v.presences.isEmpty
        ? const [VisitePresence(), VisitePresence()]
        : v.presences;
    return [
      pw.SizedBox(height: 2),
      _bar(
        'Identification des Représentants des Organismes Présents lors de '
        'la Visite',
      ),
      pw.SizedBox(height: 2),
      _bar('Liste de Présence'),
      _row([
        for (final (i, title) in const [
          'Nom & Prénom',
          'Organisme',
          'Fonction',
          'Coordonnées',
        ].indexed)
          _C(w[i], _t(title, style: _th, align: pw.TextAlign.center),
              align: pw.Alignment.center),
      ]),
      for (final p in people)
        _row(minHeight: 15, [
          _C(w[0], _t(p.nomPrenom, style: _body)),
          _C(w[1], _t(p.organisme, style: _body)),
          _C(w[2], _t(p.fonction, style: _body)),
          _C(
            w[3],
            _t(
              [p.coordonnees, p.tel, p.email]
                  .where((s) => s.trim().isNotEmpty)
                  .toSet()
                  .join('\n'),
              style: _body,
            ),
          ),
        ]),
    ];
  }

  List<pw.Widget> _section1() {
    const w = [276.5, 56.6, 199.9];
    return [
      pw.SizedBox(height: 4),
      _bar('1° - Contexte de la Prestation & Exigences Client'),
      _row(minHeight: 26, [
        _C(w[0], _t('Désignation', style: _th, align: pw.TextAlign.center),
            fill: _lightBlue, align: pw.Alignment.center),
        _C(w[1], _t('Constat', style: _th, align: pw.TextAlign.center),
            fill: _lightBlue, align: pw.Alignment.center),
        _C(
          w[2],
          _t('Action à Engager en Cas de Non-Conformité',
              style: _th, align: pw.TextAlign.center),
          fill: _lightBlue,
          align: pw.Alignment.center,
        ),
      ]),
      for (final q in ChecklistCatalog.of(ChecklistSection.contexte))
        for (final (i, chunk) in _chunks(rows[q.index].observations).indexed)
          _row(minHeight: 30, [
            _C(
                w[0],
                _t(i == 0 ? q.label : '',
                    style: const pw.TextStyle(fontSize: 11))),
            _C(
              w[1],
              _t(i == 0 ? _ouiNon(rows[q.index].appreciation) : '',
                  style: _body, align: pw.TextAlign.center),
              align: pw.Alignment.center,
            ),
            _C(w[2], _t(chunk, style: _body)),
          ]),
    ];
  }

  // -------------------------------------------------------- page 2 (Word 3)

  List<pw.Widget> _section2() {
    const w = [221.8, 184.0, 127.2];
    final h = v.header;
    final autres = h.autreRecueilInformations.trim().isNotEmpty ||
        h.autreObservation.trim().isNotEmpty;
    return [
      _bar("2°  -  Conditions Générales de l'Ouvrage / des Blocs / des "
          'Terrasses : Visités'),
      _row([
        for (final (i, title) in const [
          'Désignation',
          "Recueil d'Informations",
          'Observation',
        ].indexed)
          _C(w[i], _t(title, style: _th, align: pw.TextAlign.center),
              fill: _lightBlue, align: pw.Alignment.center),
      ]),
      for (final q in ChecklistCatalog.of(ChecklistSection.conditions))
        _row(minHeight: 22, [
          _C(
            w[0],
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                _checkbox(rows[q.index].appreciation == '1'),
                pw.Expanded(child: _t(q.label, style: _body)),
              ],
            ),
          ),
          _C(w[1], _t(rows[q.index].recueilInformations, style: _body)),
          _C(w[2], _t(rows[q.index].observations, style: _body)),
        ]),
      _row(minHeight: 30, [
        _C(
          w[0],
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              _checkbox(autres),
              pw.Text(
                'Autres :',
                style: _body.copyWith(decoration: pw.TextDecoration.underline),
              ),
            ],
          ),
          align: pw.Alignment.topLeft,
        ),
        _C(w[1], _t(h.autreRecueilInformations, style: _body),
            align: pw.Alignment.topLeft),
        _C(w[2], _t(h.autreObservation, style: _body),
            align: pw.Alignment.topLeft),
      ]),
    ];
  }

  List<pw.Widget> _section3() {
    const w = [112.3, 107.5, 132.0, 55.7, 125.5];
    return [
      _bar('3°  - Condition(s) et/ou Situation(s)  Dangereuse(s) Constatées'),
      _row(minHeight: 28, [
        _C(w[0], _t('Elément Concerné', style: _th, align: pw.TextAlign.center),
            fill: _lightBlue, align: pw.Alignment.center),
        _C(
            w[1],
            _t('Réf. Localisation /Bloc',
                style: _th, align: pw.TextAlign.center),
            fill: _lightBlue,
            align: pw.Alignment.center),
        _C(
            w[2] + w[3],
            _t('Nature de la Situation',
                style: _th, align: pw.TextAlign.center),
            fill: _lightBlue,
            align: pw.Alignment.center),
        _C(w[4], _t('Description', style: _th, align: pw.TextAlign.center),
            fill: _lightBlue, align: pw.Alignment.center),
      ]),
      for (final q in ChecklistCatalog.of(ChecklistSection.dangers))
        for (final (i, chunk) in _chunks(rows[q.index].observations).indexed)
          _row(minHeight: 38, [
            _C(w[0],
                _t(i == 0 ? rows[q.index].elementConcerne : '', style: _body)),
            _C(w[1],
                _t(i == 0 ? rows[q.index].refLocalisation : '', style: _body)),
            _C(w[2], _t(i == 0 ? q.label : '', style: _label)),
            _C(
              w[3],
              _t(i == 0 ? _ouiNon(rows[q.index].appreciation) : '',
                  style: _body, align: pw.TextAlign.center),
              align: pw.Alignment.center,
            ),
            _C(w[4], _t(chunk, style: _body)),
          ]),
    ];
  }

  List<pw.Widget> _section4() {
    const w = [255.4, 98.9, 178.7];
    return [
      _bar('4°  - Perspectives  du  CDE en Matière  de  Planification  et  '
          "d'Investigation"),
      _row(minHeight: 24, [
        _C(w[0], _t('Conclusion', style: _th, align: pw.TextAlign.center),
            fill: _lightBlue, align: pw.Alignment.center),
        _C(w[1], _t('Appréciation', style: _th, align: pw.TextAlign.center),
            fill: _lightBlue, align: pw.Alignment.center),
        _C(w[2], _t('Recommandation', style: _th, align: pw.TextAlign.center),
            fill: _lightBlue, align: pw.Alignment.center),
      ]),
      for (final q in ChecklistCatalog.of(ChecklistSection.perspectives))
        for (final (i, chunk) in _chunks(rows[q.index].recommendations).indexed)
          _row(minHeight: 24, [
            _C(w[0], _t(i == 0 ? q.label : '', style: _body)),
            _C(
              w[1],
              _t(i == 0 ? _ouiNon(rows[q.index].appreciation) : '',
                  style: _body, align: pw.TextAlign.center),
              align: pw.Alignment.center,
            ),
            _C(w[2], _t(chunk, style: _body)),
          ]),
      for (final (i, chunk) in _chunks(v.header.autrePerspectif).indexed)
        _row(minHeight: 36, [
          _C(
            _width,
            pw.RichText(
              text: pw.TextSpan(
                children: [
                  if (i == 0)
                    pw.TextSpan(
                      text: 'Autre Commentaire : ',
                      style: pw.TextStyle(
                        font: assets.boldItalic,
                        fontSize: 10.5,
                        decoration: pw.TextDecoration.underline,
                      ),
                    ),
                  pw.TextSpan(text: chunk, style: _body),
                ],
              ),
            ),
          ),
        ]),
    ];
  }

  // -------------------------------------------------------- page 3 (Word 4)

  List<pw.Widget> _photos() {
    const w = [137.8, 117.6, 140.6, 137.0];
    pw.Widget photo(Uint8List? bytes) => bytes == null
        ? pw.Container(color: _photoFill)
        : pw.Image(pw.MemoryImage(bytes), fit: pw.BoxFit.contain);
    pw.Widget comment(String text) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              'Commentaire :',
              style: pw.TextStyle(
                font: assets.italic,
                fontSize: 10.5,
                decoration: pw.TextDecoration.underline,
              ),
            ),
            pw.SizedBox(height: 3),
            pw.Text(
              _plain(text),
              style: const pw.TextStyle(fontSize: 9),
              maxLines: 16,
              overflow: pw.TextOverflow.clip,
            ),
          ],
        );
    return [
      pw.Table(
        border: pw.TableBorder.all(width: _line),
        columnWidths: {
          for (var i = 0; i < 4; i++) i: pw.FixedColumnWidth(w[i]),
        },
        children: [
          pw.TableRow(
            verticalAlignment: pw.TableCellVerticalAlignment.full,
            children: [
              pw.Container(
                height: 127,
                padding: const pw.EdgeInsets.all(3),
                child: photo(data.photo1),
              ),
              pw.Padding(
                padding: const pw.EdgeInsets.all(4),
                child: comment(v.header.commentaire1),
              ),
              pw.Container(
                height: 127,
                padding: const pw.EdgeInsets.all(3),
                child: photo(data.photo2),
              ),
              pw.Padding(
                padding: const pw.EdgeInsets.all(4),
                child: comment(v.header.commentaire2),
              ),
            ],
          ),
        ],
      ),
      _row(minHeight: 20, [
        _C(185.8, _t('Réf. Affaire', style: _label, align: pw.TextAlign.right),
            align: pw.Alignment.centerRight),
        _C(_width - 185.8, _t(_affaireRef, style: _label)),
      ]),
    ];
  }

  List<pw.Widget> _section5() {
    const w = [185.8, 69.6, 277.6];
    final director = v.checklistDirecteur;
    String avis(int i) {
      if (i >= director.length) return '';
      final a = director[i].appreciation;
      if (i == 0 && a != '1' && a != '0') return 'En instance';
      return _ouiNon(a);
    }

    final responsable = director.length > 4
        ? (director[4].appreciation == '1'
            ? 'AVIS FAVORABLE'
            : (director[4].appreciation == null ? '' : 'AVIS DEFAVORABLE'))
        : '';
    return [
      _bar(
        "5°- Critères d'Approbation du Rendu de la Visite d'Examen de la "
        'Faisabilité de la Mission DEX',
        top: false,
      ),
      _row(minHeight: 30, [
        _C(
            w[0],
            _t('DESIGNATION DU CRITERE',
                style: _th, align: pw.TextAlign.center),
            fill: _lightBlue,
            align: pw.Alignment.center),
        _C(w[1], _t('AVIS', style: _th, align: pw.TextAlign.center),
            fill: _lightBlue, align: pw.Alignment.center),
        _C(w[2],
            _t('OBSERVATION / RESERVE', style: _th, align: pw.TextAlign.center),
            fill: _lightBlue, align: pw.Alignment.center),
      ]),
      for (final (i, label) in ChecklistCatalog.criteresDirecteur.indexed)
        _row(minHeight: 32, [
          _C(w[0], _t(label, style: const pw.TextStyle(fontSize: 11))),
          _C(w[1], _t(avis(i), style: _body, align: pw.TextAlign.center),
              align: pw.Alignment.center),
          _C(
            w[2],
            _t(i < director.length ? director[i].observations : '',
                style: _body),
          ),
        ]),
      _row(minHeight: 34, [
        _C(
          w[0] + w[1],
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              _t('AVIS DU RESPONSABLE :', style: _label),
              _t('Directeur du CDE', style: _body),
            ],
          ),
          align: pw.Alignment.centerRight,
        ),
        _C(w[2], _t(responsable, style: _label)),
      ]),
    ];
  }

  List<pw.Widget> _signatures() {
    final lieu = (v.context.structureName ?? '').trim();
    final ingenieur = v.validationIngenieurName ?? data.chargeAffaire ?? '';
    pw.Widget lieuDate(String date) => pw.RichText(
          textAlign: pw.TextAlign.center,
          text: pw.TextSpan(
            children: [
              pw.TextSpan(
                text: lieu.isEmpty ? 'Lieu' : lieu,
                style: const pw.TextStyle(
                  fontSize: 10.5,
                  background: pw.BoxDecoration(color: _highlight),
                ),
              ),
              pw.TextSpan(text: ', Le ', style: _body),
              pw.TextSpan(text: date, style: _label),
            ],
          ),
        );
    pw.Widget placeholder(String text) => pw.Text(
          text,
          style: const pw.TextStyle(fontSize: 10.5, color: _lightGrey),
        );
    pw.Widget ing(String label, String name) => pw.RichText(
          textAlign: pw.TextAlign.center,
          text: pw.TextSpan(
            children: [
              pw.TextSpan(
                text: label,
                style: _label.copyWith(
                  decoration: pw.TextDecoration.underline,
                ),
              ),
              pw.TextSpan(text: ' $name', style: _body),
            ],
          ),
        );

    return [
      pw.Table(
        border: pw.TableBorder.all(width: _line),
        columnWidths: const {
          0: pw.FixedColumnWidth(212.6),
          1: pw.FixedColumnWidth(320.4),
        },
        children: [
          pw.TableRow(
            decoration: const pw.BoxDecoration(color: _navy),
            children: [
              for (final title in const [
                "Ingénieur (s) chargé (s) d'Affaire",
                'AVIS  /  APPROBATION',
              ])
                pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(vertical: 4),
                  child: pw.Text(
                    title,
                    textAlign: pw.TextAlign.center,
                    style: pw.TextStyle(
                      font: assets.bold,
                      fontSize: 10.5,
                      color: PdfColors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
            ],
          ),
          pw.TableRow(
            verticalAlignment: pw.TableCellVerticalAlignment.full,
            children: [
              pw.Container(
                height: 220,
                padding: const pw.EdgeInsets.all(5),
                child: pw.Column(
                  children: [
                    lieuDate(_serverDate(v.dateValidationIngenieur)),
                    pw.SizedBox(height: 10),
                    ing('ING-1 :', ingenieur),
                    pw.SizedBox(height: 4),
                    placeholder('[Signature-1]'),
                    pw.Spacer(),
                    ing('ING-2 :', ''),
                    pw.SizedBox(height: 4),
                    placeholder('[Signature-2]'),
                    pw.SizedBox(height: 40),
                  ],
                ),
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.stretch,
                children: [
                  pw.Container(
                    height: 106,
                    padding: const pw.EdgeInsets.all(5),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          "Commentaire (Dans le cas d'un Avis Défavorable) :",
                          style: pw.TextStyle(
                            font: assets.boldItalic,
                            fontSize: 10.5,
                            decoration: pw.TextDecoration.underline,
                          ),
                        ),
                        pw.SizedBox(height: 6),
                        pw.Text(
                          _plain(v.commentairesDirecteur ?? ''),
                          style: _body,
                          maxLines: 6,
                        ),
                      ],
                    ),
                  ),
                  pw.Container(height: _line, color: PdfColors.black),
                  pw.Container(
                    height: 113,
                    padding: const pw.EdgeInsets.all(5),
                    child: pw.Column(
                      children: [
                        pw.SizedBox(height: 8),
                        lieuDate(_serverDate(v.dateReponseDirecteur)),
                        pw.SizedBox(height: 12),
                        _t(v.validationDirecteurName ?? '', style: _body),
                        pw.SizedBox(height: 4),
                        placeholder('[Signature]'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ];
  }

  pw.Widget _notes() {
    final style = pw.TextStyle(
      font: assets.italic,
      fontSize: 8.5,
      color: _grey,
    );
    return pw.Container(
      margin: const pw.EdgeInsets.only(top: 4),
      padding: const pw.EdgeInsets.all(6),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: _boxGrey, width: 1),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.stretch,
        children: [
          pw.RichText(
            textAlign: pw.TextAlign.justify,
            text: pw.TextSpan(
              style: style,
              children: [
                pw.TextSpan(
                  text: 'Important :',
                  style: style.copyWith(
                    decoration: pw.TextDecoration.underline,
                  ),
                ),
                const pw.TextSpan(
                  text: " A l'issue de la visite d'examen de la faisabilité "
                      'de la prestation commandée, il est demandé aux chargés '
                      "d'affaires de constituer un reportage photographique "
                      'pour chaque affaire, à partager avec le responsable de '
                      'structure pour traçabilité et approbation du présent '
                      'compte rendu.',
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 5),
          pw.Text(
            'NB : En annexe est joint le détail de calcul de la surface '
            'totale construite, établi conformément à la nomenclature des '
            'ouvrages objet de la commande.',
            textAlign: pw.TextAlign.justify,
            style: style,
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------- page 4 (Word 5)

  List<pw.Widget> _annex() {
    const w = [86.4, 87.4, 120.5, 70.6, 80.6, 87.5];
    final small = pw.TextStyle(font: assets.bold, fontSize: 9.5);
    pw.Widget dashed() => pw.Container(
          height: 0,
          margin: const pw.EdgeInsets.symmetric(vertical: 3),
          decoration: const pw.BoxDecoration(
            border: pw.Border(
              top: pw.BorderSide(
                width: 0.6,
                style: pw.BorderStyle.dashed,
              ),
            ),
          ),
        );
    pw.Widget stacked(List<String> labels) => pw.Column(
          children: [
            for (final (i, l) in labels.indexed) ...[
              if (i > 0) dashed(),
              pw.Text(l, style: small, textAlign: pw.TextAlign.center),
            ],
          ],
        );
    final blocs = [
      ...v.blocs,
      for (var i = v.blocs.length; i < 3; i++) null,
    ];
    return [
      pw.SizedBox(height: 6),
      pw.Center(
        child: pw.Text(
          'ANNEXE',
          style: pw.TextStyle(font: assets.bold, fontSize: 22),
        ),
      ),
      pw.SizedBox(height: 12),
      _row(top: true, [
        _C(
          _width,
          pw.Text(
            'DETAIL DE CALCUL DE LA SURFACE TOTALE CONSTRUITE',
            textAlign: pw.TextAlign.center,
            style: pw.TextStyle(font: assets.bold, fontSize: 10.5),
          ),
          align: pw.Alignment.center,
        ),
      ]),
      _row(padding: const pw.EdgeInsets.all(4), [
        _C(
            w[0],
            pw.Text("Désignation de l'Ouvrage / Bloc(s) / Terrasse(s)",
                style: small),
            align: pw.Alignment.topLeft),
        _C(
          w[1],
          pw.Text(
            'Typologie de la Structure (Béton Armé, Charpente Métallique, '
            'Maçonnerie,...)',
            style: small,
          ),
          align: pw.Alignment.topLeft,
        ),
        _C(
          w[2],
          stacked(const [
            'Emprise Moyenne (Bâtiments) – m²',
            'Emprise à la Base (Ouvrages en Hauteur/Réseaux) – m²',
            'Longueur Ouvrages Linéaires (Murs ...) – ml',
          ]),
          align: pw.Alignment.topCenter,
        ),
        _C(
          w[3],
          stacked(const [
            'Nbre de Niveaux Bâtiments',
            'Hauteur Ouvrage - ml',
            'Hauteur Ouvrage - ml',
          ]),
          align: pw.Alignment.topCenter,
        ),
        _C(w[4],
            pw.Text('Nbre de Bloc(s) / Ouvrages / Terrasse(s)', style: small),
            align: pw.Alignment.topLeft),
        _C(
          w[5],
          pw.Text('Surface Calculée – m²',
              style: small, textAlign: pw.TextAlign.center),
          align: pw.Alignment.topCenter,
        ),
      ]),
      for (final b in blocs)
        _row(minHeight: 13.5, [
          _C(w[0], _t(b?.designation, style: _body)),
          _C(w[1], _t(b?.typologie, style: _body)),
          _C(w[2], _t(b?.emprise, style: _body, align: pw.TextAlign.center),
              align: pw.Alignment.center),
          _C(w[3], _t(b?.niveauBloc, style: _body, align: pw.TextAlign.center),
              align: pw.Alignment.center),
          _C(w[4], _t(b?.nombreBloc, style: _body, align: pw.TextAlign.center),
              align: pw.Alignment.center),
          _C(
            w[5],
            _t(
              b == null
                  ? ''
                  : SurfaceCalculator.format(SurfaceCalculator.rowSurface(b)),
              style: _body,
              align: pw.TextAlign.center,
            ),
            align: pw.Alignment.center,
          ),
        ]),
      _row(minHeight: 13.5, [
        _C(
          w[0] + w[1] + w[2] + w[3] + w[4],
          _t('Surface Totale Construite Calculée [m²]',
              style: _label, align: pw.TextAlign.right),
          align: pw.Alignment.centerRight,
        ),
        _C(
          w[5],
          _t(
            v.blocs.isEmpty
                ? ''
                : SurfaceCalculator.format(
                    SurfaceCalculator.totalSurface(v.blocs),
                  ),
            style: _label,
            align: pw.TextAlign.center,
          ),
          align: pw.Alignment.center,
        ),
      ]),
      pw.SizedBox(height: 40),
      pw.Container(
        margin: const pw.EdgeInsets.only(left: 9),
        padding: const pw.EdgeInsets.all(7),
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: _boxGrey, width: 1),
        ),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              'Commentaire :',
              style: pw.TextStyle(
                font: assets.italic,
                fontSize: 10.5,
                decoration: pw.TextDecoration.underline,
              ),
            ),
            for (var i = 0; i < 3; i++)
              pw.Container(
                height: 14,
                decoration: const pw.BoxDecoration(
                  border: pw.Border(
                    bottom: pw.BorderSide(
                      width: 0.8,
                      style: pw.BorderStyle.dotted,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    ];
  }
}
