import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/demo/demo.dart';
import '../../../../core/forms/form_rules.dart';
import '../../../../core/forms/form_schema.dart';
import '../../../../design_system/design_system.dart';
import '../../domain/entities/fiche.dart';
import 'signature_pad.dart';

/// Renders one schema field. Pure UI: reads [value], reports [onChanged].
class FormFieldView extends StatelessWidget {
  const FormFieldView({
    super.key,
    required this.field,
    required this.value,
    required this.onChanged,
    required this.showError,
    required this.readOnly,
    required this.signerName,
  });

  final FieldDef field;
  final Object? value;
  final ValueChanged<Object?> onChanged;
  final bool showError;
  final bool readOnly;
  final String signerName;

  bool get _hasError =>
      showError && field.required && !FormRules.hasValue(value);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: field.labelKey.tr(),
            children: [
              if (field.required)
                TextSpan(
                  text: ' *',
                  style: TextStyle(color: scheme.error),
                ),
            ],
          ),
          style: text.labelLarge?.copyWith(
            color: _hasError ? scheme.error : null,
          ),
        ),
        const SizedBox(height: DeSpace.sm),
        _input(context),
        if (_hasError) ...[
          const SizedBox(height: DeSpace.xs),
          Text(
            'form.required_error'.tr(),
            style: text.labelSmall?.copyWith(color: scheme.error),
          ),
        ],
      ],
    );
  }

  Widget _input(BuildContext context) {
    return switch (field.kind) {
      FieldKind.text => _TextInput(
          initial: value as String? ?? '',
          hint: field.hintKey?.tr(),
          readOnly: readOnly,
          onChanged: onChanged,
        ),
      FieldKind.longText => _TextInput(
          initial: value as String? ?? '',
          hint: field.hintKey?.tr(),
          readOnly: readOnly,
          onChanged: onChanged,
          minLines: 3,
        ),
      FieldKind.number => _TextInput(
          initial: value?.toString() ?? '',
          readOnly: readOnly,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,-]'))],
          onChanged: (v) => onChanged(v.isEmpty ? null : v),
        ),
      FieldKind.yesNo => _YesNoInput(
          value: value as bool?,
          readOnly: readOnly,
          onChanged: onChanged,
        ),
      FieldKind.choice => Wrap(
          spacing: DeSpace.sm,
          runSpacing: DeSpace.sm,
          children: [
            for (final option in field.options)
              ChoiceChip(
                label: Text(option.labelKey.tr()),
                selected: value == option.value,
                onSelected: readOnly
                    ? null
                    : (selected) => onChanged(selected ? option.value : null),
              ),
          ],
        ),
      FieldKind.date => _DateInput(
          value: value as DateTime?,
          readOnly: readOnly,
          onChanged: onChanged,
        ),
      FieldKind.photos => _PhotoGrid(
          photos: (value as List<Object?>? ?? const []).cast<FichePhoto>(),
          readOnly: readOnly,
          onChanged: onChanged,
        ),
      FieldKind.signature => _SignatureInput(
          value: value as SignatureData?,
          readOnly: readOnly,
          signerName: signerName,
          onChanged: onChanged,
        ),
    };
  }
}

class _TextInput extends StatefulWidget {
  const _TextInput({
    required this.initial,
    required this.readOnly,
    required this.onChanged,
    this.hint,
    this.minLines = 1,
    this.keyboardType,
    this.formatters,
  });

  final String initial;
  final bool readOnly;
  final ValueChanged<String> onChanged;
  final String? hint;
  final int minLines;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? formatters;

  @override
  State<_TextInput> createState() => _TextInputState();
}

class _TextInputState extends State<_TextInput> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initial,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      readOnly: widget.readOnly,
      minLines: widget.minLines,
      maxLines: widget.minLines == 1 ? 1 : 8,
      keyboardType:
          widget.minLines > 1 ? TextInputType.multiline : widget.keyboardType,
      inputFormatters: widget.formatters,
      decoration: InputDecoration(hintText: widget.hint),
      onChanged: widget.onChanged,
    );
  }
}

class _YesNoInput extends StatelessWidget {
  const _YesNoInput({
    required this.value,
    required this.readOnly,
    required this.onChanged,
  });

  final bool? value;
  final bool readOnly;
  final ValueChanged<Object?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<bool>(
      emptySelectionAllowed: true,
      showSelectedIcon: false,
      segments: [
        ButtonSegment(value: true, label: Text('common.yes'.tr())),
        ButtonSegment(value: false, label: Text('common.no'.tr())),
      ],
      selected: {if (value != null) value!},
      onSelectionChanged: readOnly
          ? null
          : (selection) =>
              onChanged(selection.isEmpty ? null : selection.first),
    );
  }
}

class _DateInput extends StatelessWidget {
  const _DateInput({
    required this.value,
    required this.readOnly,
    required this.onChanged,
  });

  final DateTime? value;
  final bool readOnly;
  final ValueChanged<Object?> onChanged;

  @override
  Widget build(BuildContext context) {
    final label = value == null
        ? 'form.pick_date'.tr()
        : DateFormat.yMMMMd(context.locale.toLanguageTag()).format(value!);
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        alignment: AlignmentDirectional.centerStart,
        minimumSize: const Size.fromHeight(52),
      ),
      onPressed: readOnly
          ? null
          : () async {
              final now = DateTime.now();
              final picked = await showDatePicker(
                context: context,
                initialDate: value ?? now,
                firstDate: DateTime(now.year - 5),
                lastDate: now,
              );
              if (picked != null) onChanged(picked);
            },
      icon: const Icon(Icons.event_outlined),
      label: Text(label),
    );
  }
}

class _PhotoGrid extends StatelessWidget {
  const _PhotoGrid({
    required this.photos,
    required this.readOnly,
    required this.onChanged,
  });

  final List<FichePhoto> photos;
  final bool readOnly;
  final ValueChanged<Object?> onChanged;

  Future<void> _confirmDelete(BuildContext context, FichePhoto photo) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('photos.delete_title'.tr()),
        content: Text('photos.delete_message'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text('common.cancel'.tr()),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text('photos.delete_confirm'.tr()),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      onChanged([
        for (final p in photos)
          if (p.id != photo.id) p,
      ]);
    }
  }

  void _addDemo() {
    onChanged([
      ...photos,
      FichePhoto(id: demoId(), createdAt: DateTime.now()),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    Widget tile({required Widget child, VoidCallback? onTap, String? label}) =>
        Semantics(
          button: onTap != null,
          label: label,
          child: Material(
            color: context.status.surfaceMuted,
            borderRadius: BorderRadius.circular(10),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: SizedBox(width: 96, height: 96, child: child),
            ),
          ),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: DeSpace.sm,
          runSpacing: DeSpace.sm,
          children: [
            for (var i = 0; i < photos.length; i++)
              Stack(
                children: [
                  tile(
                    label: 'photos.photo_n'.tr(namedArgs: {'n': '${i + 1}'}),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.image_outlined,
                            color: scheme.onSurfaceVariant),
                        const SizedBox(height: DeSpace.xs),
                        Text(
                          '#${i + 1}',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  if (!readOnly)
                    PositionedDirectional(
                      top: 0,
                      end: 0,
                      child: IconButton(
                        tooltip: 'photos.delete_title'.tr(),
                        style: IconButton.styleFrom(
                          backgroundColor: scheme.surface.withValues(
                            alpha: 0.85,
                          ),
                        ),
                        icon: const Icon(Icons.close_rounded, size: 18),
                        onPressed: () => _confirmDelete(context, photos[i]),
                      ),
                    ),
                ],
              ),
            if (!readOnly) ...[
              tile(
                label: 'photos.camera'.tr(),
                onTap: _addDemo,
                child: _AddTileContent(
                  icon: Icons.photo_camera_outlined,
                  label: 'photos.camera'.tr(),
                ),
              ),
              tile(
                label: 'photos.gallery'.tr(),
                onTap: _addDemo,
                child: _AddTileContent(
                  icon: Icons.photo_library_outlined,
                  label: 'photos.gallery'.tr(),
                ),
              ),
            ],
          ],
        ),
        if (!readOnly) ...[
          const SizedBox(height: DeSpace.sm),
          Text(
            'photos.demo_notice'.tr(),
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ],
    );
  }
}

class _AddTileContent extends StatelessWidget {
  const _AddTileContent({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        const SizedBox(height: DeSpace.xs),
        Text(
          label,
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: color),
        ),
      ],
    );
  }
}

class _SignatureInput extends StatelessWidget {
  const _SignatureInput({
    required this.value,
    required this.readOnly,
    required this.signerName,
    required this.onChanged,
  });

  final SignatureData? value;
  final bool readOnly;
  final String signerName;
  final ValueChanged<Object?> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final signature = value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 120,
          width: double.infinity,
          decoration: BoxDecoration(
            color: context.status.surfaceSunken,
            borderRadius: DeRadius.controlAll,
            border: Border.all(color: context.status.lineStrong),
          ),
          child: signature == null
              ? Center(
                  child: Text('signature.empty'.tr(), style: text.bodySmall),
                )
              : CustomPaint(
                  painter: SignaturePainter(
                    signature.strokes,
                    scheme.onSurface,
                  ),
                ),
        ),
        if (signature != null) ...[
          const SizedBox(height: DeSpace.xs),
          Text(
            'signature.signed_by'.tr(
              namedArgs: {
                'name': signature.signerName,
                'date': DateFormat.yMd(
                  context.locale.toLanguageTag(),
                ).add_Hm().format(signature.signedAt),
              },
            ),
            style: text.labelSmall,
          ),
        ],
        if (!readOnly) ...[
          const SizedBox(height: DeSpace.sm),
          OutlinedButton.icon(
            onPressed: () async {
              final result = await showSignaturePad(
                context,
                signerName: signerName,
              );
              if (result != null) onChanged(result);
            },
            icon: const Icon(Icons.draw_outlined),
            label: Text(
              signature == null
                  ? 'signature.sign'.tr()
                  : 'signature.resign'.tr(),
            ),
          ),
        ],
      ],
    );
  }
}
