import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

import '../../../../design_system/design_system.dart';
import '../providers/visites_providers.dart';

/// Preview of the report (form F5-P1-DEX-3, Word pages 2 to 5), with
/// print and share actions.
class VisitePdfScreen extends ConsumerWidget {
  const VisitePdfScreen({super.key, required this.localId});

  final String localId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pdf = ref.watch(visitePdfProvider(localId));
    return Scaffold(
      appBar: AppBar(title: Text('visites.pdf'.tr())),
      body: DeAsyncBody(
        value: pdf,
        onRetry: () => ref.invalidate(visitePdfProvider(localId)),
        loading: const Center(child: CircularProgressIndicator()),
        data: (bytes) => PdfPreview(
          build: (_) async => bytes,
          canChangeOrientation: false,
          canChangePageFormat: false,
          canDebug: false,
          pdfFileName: 'compte_rendu_visite_$localId.pdf',
        ),
      ),
    );
  }
}
