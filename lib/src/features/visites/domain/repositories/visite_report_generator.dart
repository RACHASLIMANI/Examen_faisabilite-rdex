import 'dart:typed_data';

import '../entities/visite.dart';

/// Produces the report PDF of a visit (form F5-P1-DEX-3, Word pages 2–5).
abstract interface class VisiteReportGenerator {
  Future<Uint8List> build(VisiteDraft visite, {String? chargeAffaire});
}
