import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/forms/form_rules.dart';
import '../../../../core/forms/form_schema.dart';
import '../../../../design_system/design_system.dart';
import '../../../auth/presentation/providers/session_controller.dart';
import '../providers/fiche_editor_controller.dart';
import '../widgets/fiche_badges.dart';
import '../widgets/form_field_view.dart';

class FicheEditorScreen extends ConsumerStatefulWidget {
  const FicheEditorScreen({super.key, required this.localId});

  final String localId;

  @override
  ConsumerState<FicheEditorScreen> createState() => _FicheEditorScreenState();
}

class _FicheEditorScreenState extends ConsumerState<FicheEditorScreen> {
  late final AppLifecycleListener _lifecycle;

  FicheEditorController get _controller =>
      ref.read(ficheEditorProvider(widget.localId).notifier);

  @override
  void initState() {
    super.initState();
    // Save immediately when the app goes to background: the OS may kill it.
    _lifecycle = AppLifecycleListener(
      onInactive: () => unawaited(_controller.flush()),
      onPause: () => unawaited(_controller.flush()),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _validate() async {
    final ok = await _controller.validate();
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    if (ok) {
      messenger.showSnackBar(SnackBar(content: Text('form.validated'.tr())));
      context.pop();
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text('form.validation_failed'.tr())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final editor = ref.watch(ficheEditorProvider(widget.localId));
    final state = editor.value;

    return PopScope(
      onPopInvokedWithResult: (_, __) => unawaited(_controller.flush()),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: 'form.close_keep_draft'.tr(),
            icon: const Icon(Icons.close_rounded),
            onPressed: () => context.pop(),
          ),
          title: state == null
              ? null
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(state.fiche.reference),
                    _SaveStatusLine(state: state),
                  ],
                ),
          actions: [
            if (state != null && !state.schema.isOfficial)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: DeSpace.md),
                child: Center(child: DeDemoTag('test_form.tag'.tr())),
              ),
          ],
          bottom: state == null || !context.isCompact
              ? null
              : PreferredSize(
                  preferredSize: const Size.fromHeight(44),
                  child: _ProgressStrip(
                    state: state,
                    onTap: _controller.goToSection,
                  ),
                ),
        ),
        body: DeAsyncBody<FicheEditorState>(
          value: editor,
          onRetry: () => ref.invalidate(ficheEditorProvider(widget.localId)),
          data: (s) => _EditorBody(state: s, controller: _controller),
        ),
        bottomNavigationBar: state == null
            ? null
            : DeBottomActionBar(
                children: [
                  if (!state.isFirst)
                    OutlinedButton(
                      onPressed: () =>
                          _controller.goToSection(state.sectionIndex - 1),
                      child: Text('form.previous'.tr()),
                    ),
                  Expanded(
                    child: !state.fiche.isEditable
                        ? OutlinedButton(
                            onPressed: () => context.pop(),
                            child: Text('common.close'.tr()),
                          )
                        : state.isLast
                            ? FilledButton.icon(
                                onPressed: _validate,
                                icon: const Icon(Icons.verified_outlined),
                                label: Text('form.validate'.tr()),
                              )
                            : FilledButton(
                                onPressed: () => _controller
                                    .goToSection(state.sectionIndex + 1),
                                child: Text(
                                  'form.next_named'.tr(
                                    namedArgs: {
                                      'title': state
                                          .schema
                                          .sections[state.sectionIndex + 1]
                                          .titleKey
                                          .tr(),
                                    },
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _SaveStatusLine extends StatelessWidget {
  const _SaveStatusLine({required this.state});

  final FicheEditorState state;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelSmall;
    final label = !state.fiche.isEditable
        ? 'form.read_only'.tr()
        : switch (state.saveStatus) {
            SaveStatus.saving => 'form.saving'.tr(),
            SaveStatus.unsaved => 'form.unsaved'.tr(),
            SaveStatus.error => 'form.save_error'.tr(),
            SaveStatus.saved => state.lastSavedAt == null
                ? 'form.saved'.tr()
                : 'form.saved_when'.tr(
                    namedArgs: {
                      'when': relativeTime(context, state.lastSavedAt!),
                    },
                  ),
          };
    return Text(
      label,
      style: state.saveStatus == SaveStatus.error
          ? style?.copyWith(color: Theme.of(context).colorScheme.error)
          : style,
    );
  }
}

/// Segmented section progress (phones). Tapping a segment jumps to it.
class _ProgressStrip extends StatelessWidget {
  const _ProgressStrip({required this.state, required this.onTap});

  final FicheEditorState state;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final sections = state.schema.sections;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        DeSpace.lg,
        0,
        DeSpace.lg,
        DeSpace.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'form.section_of'.tr(
              namedArgs: {
                'n': '${state.sectionIndex + 1}',
                'total': '${sections.length}',
                'title': state.section.titleKey.tr(),
              },
            ),
            style: Theme.of(context).textTheme.labelMedium,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: DeSpace.sm),
          Row(
            children: [
              for (var i = 0; i < sections.length; i++) ...[
                if (i > 0) const SizedBox(width: DeSpace.xs),
                Expanded(
                  child: Semantics(
                    button: true,
                    label: sections[i].titleKey.tr(),
                    child: InkWell(
                      onTap: () => onTap(i),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Container(
                          height: 6,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(3),
                            color: i == state.sectionIndex
                                ? scheme.primary
                                : FormRules.isSectionComplete(
                                    sections[i],
                                    state.values,
                                  )
                                    ? scheme.secondary
                                    : context.status.line,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _EditorBody extends ConsumerWidget {
  const _EditorBody({required this.state, required this.controller});

  final FicheEditorState state;
  final FicheEditorController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signer = ref.watch(sessionProvider).value?.fullName ?? '';
    final form = _SectionForm(
      key: ValueKey(state.sectionIndex),
      state: state,
      signerName: signer,
      onChanged: controller.setValue,
    );
    if (context.isCompact) return form;
    return Row(
      children: [
        SizedBox(
          width: 280,
          child: _SectionNav(state: state, onTap: controller.goToSection),
        ),
        VerticalDivider(width: 1, color: context.status.line),
        Expanded(child: form),
      ],
    );
  }
}

/// Section list for tablets.
class _SectionNav extends StatelessWidget {
  const _SectionNav({required this.state, required this.onTap});

  final FicheEditorState state;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(DeSpace.md),
      children: [
        Padding(
          padding: const EdgeInsets.all(DeSpace.sm),
          child: DeOverline(state.schema.titleKey.tr()),
        ),
        for (final (i, section) in state.schema.sections.indexed)
          Builder(
            builder: (context) {
              final missing = FormRules.missingRequired(
                section,
                state.values,
              ).length;
              final current = i == state.sectionIndex;
              final done = missing == 0;
              return ListTile(
                selected: current,
                selectedTileColor: scheme.primaryContainer,
                onTap: () => onTap(i),
                leading: CircleAvatar(
                  radius: 14,
                  backgroundColor: current
                      ? scheme.primary
                      : done
                          ? scheme.secondary
                          : context.status.surfaceMuted,
                  child: done && !current
                      ? Icon(Icons.check_rounded,
                          size: 16, color: scheme.onSecondary)
                      : Text(
                          '${i + 1}',
                          style: text.labelSmall?.copyWith(
                            color: current ? scheme.onPrimary : null,
                          ),
                        ),
                ),
                title: Text(section.titleKey.tr(), style: text.bodyMedium),
                subtitle: Text(
                  done
                      ? 'form.section_complete'.tr()
                      : 'form.missing_n'.tr(namedArgs: {'n': '$missing'}),
                  style: text.labelSmall,
                ),
              );
            },
          ),
      ],
    );
  }
}

class _SectionForm extends StatelessWidget {
  const _SectionForm({
    super.key,
    required this.state,
    required this.signerName,
    required this.onChanged,
  });

  final FicheEditorState state;
  final String signerName;
  final void Function(String key, Object? value) onChanged;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final SectionDef section = state.section;
    final visible = [
      for (final f in section.fields)
        if (FormRules.isVisible(f, state.values)) f,
    ];
    final required = visible.where((f) => f.required).length;
    final missing = FormRules.missingRequired(section, state.values).length;

    return DePageBody(
      children: [
        if (!state.schema.isOfficial) ...[
          DeInfoBanner(
            tone: DeToneKind.warning,
            icon: Icons.science_outlined,
            title: 'test_form.banner_title'.tr(),
            message: 'test_form.banner_message'.tr(),
          ),
          const SizedBox(height: DeSpace.lg),
        ],
        if (!state.fiche.isEditable) ...[
          DeInfoBanner(
            icon: Icons.lock_outline_rounded,
            message: 'form.read_only_message'.tr(),
          ),
          const SizedBox(height: DeSpace.lg),
        ],
        Text(
          '${state.sectionIndex + 1}. ${section.titleKey.tr()}',
          style: text.titleLarge,
        ),
        if (section.descriptionKey != null) ...[
          const SizedBox(height: DeSpace.xs),
          Text(section.descriptionKey!.tr(), style: text.bodySmall),
        ],
        const SizedBox(height: DeSpace.xs),
        Text(
          'form.required_progress'.tr(
            namedArgs: {'done': '${required - missing}', 'total': '$required'},
          ),
          style: text.labelSmall,
        ),
        const SizedBox(height: DeSpace.lg),
        DeCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, field) in visible.indexed) ...[
                if (i > 0) const SizedBox(height: DeSpace.xl),
                FormFieldView(
                  field: field,
                  value: state.values[field.key],
                  showError: state.showErrors,
                  readOnly: !state.fiche.isEditable,
                  signerName: signerName,
                  onChanged: (v) => onChanged(field.key, v),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
