import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/visite.dart';
import '../../domain/repositories/visite_report_generator.dart';
import 'visite_pdf_assets.dart';
import 'visite_pdf_builder.dart';

/// Builds the report PDF of a visit: photos from disk, or downloaded from
/// their server URL when they were taken on another device.
@LazySingleton(as: VisiteReportGenerator)
class VisiteReportService implements VisiteReportGenerator {
  VisiteReportService(this._dio);

  final Dio _dio;

  @override
  Future<Uint8List> build(VisiteDraft visite, {String? chargeAffaire}) async {
    return buildVisitePdf(
      VisitePdfData(
        visite: visite,
        chargeAffaire: chargeAffaire,
        photo1: await _photo(visite.photo1),
        photo2: await _photo(visite.photo2),
      ),
      await loadVisitePdfAssets(),
    );
  }

  Future<Uint8List?> _photo(VisitePhoto p) async {
    final path = p.localPath;
    if (path != null && File(path).existsSync()) {
      return File(path).readAsBytes();
    }
    final url = p.remoteUrl;
    if (url == null) return null;
    try {
      // Public storage URL (`asset('documents/…')`); the API token is only
      // attached to API-host requests by AuthInterceptor.
      final response = await _dio.get<List<int>>(
        url,
        options: Options(responseType: ResponseType.bytes),
      );
      final data = response.data;
      return data == null ? null : Uint8List.fromList(data);
    } on DioException {
      return null; // Printed as the empty photo frame.
    }
  }
}
