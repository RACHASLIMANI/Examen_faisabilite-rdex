import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../design_system/design_system.dart';

/// Text field owning its controller, so autosave rebuilds never move the
/// cursor. [value] only seeds the field (and resets it when [fieldKey]
/// changes).
class VisiteTextField extends StatefulWidget {
  const VisiteTextField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.enabled = true,
    this.required = false,
    this.showError = false,
    this.maxLines = 1,
    this.number = false,
    this.hint,
    this.labelAsPlaceholder = false,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final bool enabled;
  final bool required;
  final bool showError;
  final int maxLines;
  final bool number;
  final String? hint;

  /// Shows [label] as a wrapping placeholder inside the empty field (long
  /// official wordings would be cut on one line); it becomes the floating
  /// label once a value is typed. [hint] is ignored.
  final bool labelAsPlaceholder;

  @override
  State<VisiteTextField> createState() => _VisiteTextFieldState();
}

class _VisiteTextFieldState extends State<VisiteTextField> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.value);

  @override
  void didUpdateWidget(VisiteTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // External change (download, option picked): follow it.
    if (widget.value != _controller.text && widget.value != oldWidget.value) {
      _controller.text = widget.value;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final missing =
        widget.showError && widget.required && widget.value.trim().isEmpty;
    final label = widget.required ? '${widget.label} *' : widget.label;
    final placeholder = widget.labelAsPlaceholder && _controller.text.isEmpty;
    return Padding(
      padding: const EdgeInsets.only(bottom: DeSpace.md),
      child: TextField(
        controller: _controller,
        enabled: widget.enabled,
        minLines: widget.maxLines > 1 ? 2 : 1,
        maxLines: widget.maxLines,
        keyboardType: widget.number
            ? const TextInputType.numberWithOptions(decimal: true, signed: true)
            : (widget.maxLines > 1 ? TextInputType.multiline : null),
        inputFormatters: widget.number
            ? [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,\- ]'))]
            : null,
        onChanged: (v) {
          // Placeholder <-> floating label switches with emptiness.
          if (widget.labelAsPlaceholder) setState(() {});
          widget.onChanged(v);
        },
        decoration: InputDecoration(
          labelText: placeholder ? null : label,
          hintText: widget.labelAsPlaceholder
              ? (placeholder ? label : null)
              : widget.hint,
          hintMaxLines: 3,
          errorText: missing ? 'visites.form.required'.tr() : null,
        ),
      ),
    );
  }
}

/// OUI / NON answer stored as '1' / '0' (backend `appreciation`).
class VisiteYesNo extends StatelessWidget {
  const VisiteYesNo({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.enabled = true,
    this.showError = false,
  });

  final String label;
  final String? value;
  final ValueChanged<String> onChanged;
  final bool enabled;
  final bool showError;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final missing = showError && (value == null || value!.isEmpty);
    return Padding(
      padding: const EdgeInsets.only(bottom: DeSpace.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label *', style: text.labelLarge),
          const SizedBox(height: DeSpace.xs),
          SegmentedButton<String>(
            emptySelectionAllowed: true,
            segments: [
              ButtonSegment(value: '1', label: Text('visites.form.oui'.tr())),
              ButtonSegment(value: '0', label: Text('visites.form.non'.tr())),
            ],
            selected: {if (value == '1' || value == '0') value!},
            onSelectionChanged: enabled
                ? (s) {
                    if (s.isNotEmpty) onChanged(s.first);
                  }
                : null,
          ),
          if (missing)
            Padding(
              padding: const EdgeInsets.only(top: DeSpace.xs),
              child: Text(
                'visites.form.required'.tr(),
                style: text.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// OUI / NON answer as two check boxes, only one of which can be ticked.
/// Stored as '1' / '0' like [VisiteYesNo]; nothing ticked = not answered.
class VisiteYesNoCheck extends StatelessWidget {
  const VisiteYesNoCheck({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.enabled = true,
    this.showError = false,
  });

  final String? label;
  final String? value;
  final ValueChanged<String> onChanged;
  final bool enabled;
  final bool showError;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final missing = showError && value != '1' && value != '0';

    Widget box(String answer, String caption) => MergeSemantics(
          child: InkWell(
            borderRadius: DeRadius.controlAll,
            onTap: enabled ? () => onChanged(answer) : null,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: kDeMinTouchTarget),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Checkbox(
                    value: value == answer,
                    // Ticking the other box moves the answer; a ticked box
                    // stays ticked (an answer is required).
                    onChanged: enabled ? (_) => onChanged(answer) : null,
                  ),
                  Text(caption, style: text.labelLarge),
                  const SizedBox(width: DeSpace.md),
                ],
              ),
            ),
          ),
        );

    return Padding(
      padding: const EdgeInsets.only(bottom: DeSpace.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null) Text('$label *', style: text.labelLarge),
          Wrap(
            spacing: DeSpace.md,
            children: [
              box('1', 'visites.form.oui'.tr()),
              box('0', 'visites.form.non'.tr()),
            ],
          ),
          if (missing)
            Text(
              'visites.form.required'.tr(),
              style: text.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
        ],
      ),
    );
  }
}

/// Dropdown of the official Word list, optionally plus "Autre…" (free
/// text, see [VisiteOptionField.allowOther]). The
/// stored value is the chosen text itself (backend field is free text).
class VisiteOptionField extends StatefulWidget {
  const VisiteOptionField({
    super.key,
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
    this.enabled = true,
    this.required = false,
    this.showError = false,
    this.hint,
    this.allowOther = false,
  });

  /// Offers "Autre…" (free text) besides [options]. When false, the entry
  /// only remains for a stored value that is not in the list, so existing
  /// free text is still shown and editable.
  final bool allowOther;

  final String label;
  final List<String> options;
  final String value;
  final ValueChanged<String> onChanged;
  final bool enabled;
  final bool required;
  final bool showError;

  /// Placeholder shown while empty.
  final String? hint;

  @override
  State<VisiteOptionField> createState() => _VisiteOptionFieldState();
}

class _VisiteOptionFieldState extends State<VisiteOptionField> {
  static const _other = '\u0000other';
  late bool _freeText = _isFreeText(widget.value);

  bool _isFreeText(String value) =>
      value.isNotEmpty && !widget.options.contains(value);

  @override
  void didUpdateWidget(VisiteOptionField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // External change (list item removed, download): follow the value.
    if (widget.value != oldWidget.value && widget.value.isNotEmpty) {
      _freeText = _isFreeText(widget.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final selected = _freeText
        ? _other
        : (widget.options.contains(widget.value) ? widget.value : null);
    final missing =
        widget.showError && widget.required && widget.value.trim().isEmpty;
    final offerOther = widget.allowOther || _freeText;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: DeSpace.md),
          child: DropdownButtonFormField<String>(
            // initialValue is read once: rebuild when the value changes.
            key: ValueKey(selected),
            initialValue: selected,
            isExpanded: true,
            hint: widget.hint == null
                ? null
                : Text(widget.hint!, overflow: TextOverflow.ellipsis),
            decoration: InputDecoration(
              labelText: widget.required ? '${widget.label} *' : widget.label,
              errorText:
                  missing && !_freeText ? 'visites.form.required'.tr() : null,
            ),
            items: [
              for (final o in widget.options)
                DropdownMenuItem(
                  value: o,
                  child: Text(o, maxLines: 3, overflow: TextOverflow.ellipsis),
                ),
              if (offerOther)
                DropdownMenuItem(
                  value: _other,
                  child: Text('visites.form.other'.tr()),
                ),
            ],
            selectedItemBuilder: (context) => [
              for (final o in widget.options)
                Text(o, maxLines: 1, overflow: TextOverflow.ellipsis),
              if (offerOther) Text('visites.form.other'.tr()),
            ],
            onChanged: widget.enabled
                ? (v) {
                    if (v == null) return;
                    setState(() => _freeText = v == _other);
                    widget.onChanged(v == _other ? '' : v);
                  }
                : null,
          ),
        ),
        if (_freeText)
          VisiteTextField(
            label: 'visites.form.other_text'.tr(),
            hint: widget.hint,
            value: widget.value,
            onChanged: widget.onChanged,
            enabled: widget.enabled,
            required: widget.required,
            showError: widget.showError,
            maxLines: 4,
          ),
      ],
    );
  }
}

/// Date picker field (JJ/MM/AAAA).
class VisiteDateField extends StatelessWidget {
  const VisiteDateField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.enabled = true,
    this.showError = false,
    this.hint,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final bool enabled;
  final bool showError;

  /// Placeholder shown while empty.
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final v = value;
    return Padding(
      padding: const EdgeInsets.only(bottom: DeSpace.md),
      child: InkWell(
        borderRadius: DeRadius.cardAll,
        onTap: !enabled
            ? null
            : () async {
                final now = DateTime.now();
                final picked = await showDatePicker(
                  context: context,
                  initialDate: v ?? now,
                  firstDate: DateTime(now.year - 5),
                  lastDate: DateTime(now.year + 2),
                );
                if (picked != null) onChanged(picked);
              },
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: '$label *',
            suffixIcon: const Icon(Icons.event_outlined),
            errorText:
                showError && v == null ? 'visites.form.required'.tr() : null,
          ),
          child: Text(
            v == null
                ? (hint ?? 'JJ/MM/AAAA')
                : '${v.day.toString().padLeft(2, '0')}/'
                    '${v.month.toString().padLeft(2, '0')}/${v.year}',
          ),
        ),
      ),
    );
  }
}

/// Visit duration "HH:MM" picked with the time picker.
class VisiteDurationField extends StatelessWidget {
  const VisiteDurationField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.enabled = true,
    this.showError = false,
    this.hint,
  });

  final String label;
  final String? value;
  final ValueChanged<String> onChanged;
  final bool enabled;
  final bool showError;

  /// Placeholder shown while empty.
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final v = value;
    return Padding(
      padding: const EdgeInsets.only(bottom: DeSpace.md),
      child: InkWell(
        borderRadius: DeRadius.cardAll,
        onTap: !enabled
            ? null
            : () async {
                final parts = (v ?? '00:00').split(':');
                final picked = await showTimePicker(
                  context: context,
                  initialEntryMode: TimePickerEntryMode.input,
                  helpText: label,
                  initialTime: TimeOfDay(
                    hour: int.tryParse(parts.first) ?? 0,
                    minute: int.tryParse(parts.last) ?? 0,
                  ),
                  builder: (context, child) => MediaQuery(
                    data: MediaQuery.of(context)
                        .copyWith(alwaysUse24HourFormat: true),
                    child: child!,
                  ),
                );
                if (picked != null) {
                  onChanged(
                    '${picked.hour.toString().padLeft(2, '0')}:'
                    '${picked.minute.toString().padLeft(2, '0')}',
                  );
                }
              },
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: '$label *',
            suffixIcon: const Icon(Icons.timer_outlined),
            errorText: showError && (v == null || v.isEmpty)
                ? 'visites.form.required'.tr()
                : null,
          ),
          child: Text(v == null || v.isEmpty ? (hint ?? 'HH:MM') : v),
        ),
      ),
    );
  }
}
