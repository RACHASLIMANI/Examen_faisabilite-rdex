import 'package:flutter/services.dart';
import 'package:pdf/widgets.dart' as pw;

import 'visite_pdf_builder.dart';

/// Loads the report fonts and images from the app bundle.
///
/// Fonts: URW Bookman (free clone of Bookman Old Style, the font of the
/// official Word form; AGPL with a font-embedding exception, see
/// `assets/fonts/URW-BASE35-LICENSE.txt`). Bookman Old Style itself is a
/// commercial font and is not bundled.
Future<VisitePdfAssets> loadVisitePdfAssets([AssetBundle? bundle]) async {
  final b = bundle ?? rootBundle;
  Future<pw.Font> font(String name) async =>
      pw.Font.ttf(await b.load('assets/fonts/$name.ttf'));
  return VisitePdfAssets(
    regular: await font('URWBookman-Light'),
    bold: await font('URWBookman-Demi'),
    italic: await font('URWBookman-LightItalic'),
    boldItalic: await font('URWBookman-DemiItalic'),
    logo: (await b.load('assets/pdf/ctc_logo.png')).buffer.asUint8List(),
  );
}
