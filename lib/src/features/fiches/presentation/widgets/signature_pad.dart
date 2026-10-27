import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../design_system/design_system.dart';
import '../../domain/entities/fiche.dart';

/// Paints normalized signature strokes into any box size.
class SignaturePainter extends CustomPainter {
  SignaturePainter(this.strokes, this.color);

  final List<List<SignaturePoint>> strokes;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    for (final stroke in strokes) {
      if (stroke.isEmpty) continue;
      final path = Path()
        ..moveTo(stroke.first.x * size.width, stroke.first.y * size.height);
      for (final p in stroke.skip(1)) {
        path.lineTo(p.x * size.width, p.y * size.height);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(SignaturePainter oldDelegate) => true;
}

/// Opens the drawing pad; returns null when cancelled.
Future<SignatureData?> showSignaturePad(
  BuildContext context, {
  required String signerName,
}) {
  return showDialog<SignatureData>(
    context: context,
    builder: (_) => _SignatureDialog(signerName: signerName),
  );
}

class _SignatureDialog extends StatefulWidget {
  const _SignatureDialog({required this.signerName});

  final String signerName;

  @override
  State<_SignatureDialog> createState() => _SignatureDialogState();
}

class _SignatureDialogState extends State<_SignatureDialog> {
  final List<List<SignaturePoint>> _strokes = [];

  void _add(Offset local, Size size, {bool start = false}) {
    final point = SignaturePoint(
      (local.dx / size.width).clamp(0.0, 1.0),
      (local.dy / size.height).clamp(0.0, 1.0),
    );
    setState(() {
      if (start || _strokes.isEmpty) _strokes.add([]);
      _strokes.last.add(point);
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AlertDialog(
      title: Text('signature.title'.tr()),
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'signature.signer'.tr(namedArgs: {'name': widget.signerName}),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: DeSpace.md),
            AspectRatio(
              aspectRatio: 480 / 220,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final size = constraints.biggest;
                  return Semantics(
                    label: 'signature.area'.tr(),
                    child: GestureDetector(
                      onPanStart: (d) =>
                          _add(d.localPosition, size, start: true),
                      onPanUpdate: (d) => _add(d.localPosition, size),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: context.status.surfaceSunken,
                          borderRadius: DeRadius.controlAll,
                          border: Border.all(color: context.status.lineStrong),
                        ),
                        child: CustomPaint(
                          painter: SignaturePainter(
                            _strokes,
                            scheme.onSurface,
                          ),
                          size: size,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _strokes.isEmpty ? null : () => setState(_strokes.clear),
          child: Text('signature.clear'.tr()),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('common.cancel'.tr()),
        ),
        FilledButton(
          onPressed: _strokes.isEmpty
              ? null
              : () => Navigator.pop(
                    context,
                    SignatureData(
                      strokes: [for (final s in _strokes) List.of(s)],
                      signerName: widget.signerName,
                      signedAt: DateTime.now(),
                    ),
                  ),
          child: Text('signature.confirm'.tr()),
        ),
      ],
    );
  }
}
