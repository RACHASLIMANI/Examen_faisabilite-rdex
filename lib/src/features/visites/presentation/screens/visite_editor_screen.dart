import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/design_system.dart';
import '../../../../routing/app_routes.dart';
import '../../domain/rules/engineer_completeness.dart';
import '../providers/visites_providers.dart';
import '../widgets/visite_form_steps.dart';

/// Editor of the preliminary visit report, one step per backend section.
/// Changes are kept on the device (autosave); sending is explicit.
class VisiteEditorScreen extends ConsumerStatefulWidget {
  const VisiteEditorScreen({super.key, required this.localId, this.reveal});

  final String localId;

  /// Step to show with errors (reported by the completeness check).
  final CompletenessStep? reveal;

  @override
  ConsumerState<VisiteEditorScreen> createState() => _VisiteEditorScreenState();
}

class _VisiteEditorScreenState extends ConsumerState<VisiteEditorScreen> {
  late final AppLifecycleListener _lifecycle;
  bool _revealed = false;

  VisiteEditorController get _controller =>
      ref.read(visiteEditorProvider(widget.localId).notifier);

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

  Future<void> _save() async {
    final saved = await _controller.save();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          (saved ? 'visites.saved_confirm' : 'visites.save.error').tr(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final editor = ref.watch(visiteEditorProvider(widget.localId));
    final state = editor.value;
    final titles = visiteStepTitles();

    final reveal = widget.reveal;
    if (state != null && reveal != null && !_revealed) {
      _revealed = true;
      WidgetsBinding.instance
          .addPostFrameCallback((_) => _controller.revealStep(reveal));
    }

    return PopScope(
      onPopInvokedWithResult: (_, __) => unawaited(_controller.flush()),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: 'visites.close_keep'.tr(),
            icon: const Icon(Icons.close_rounded),
            onPressed: () => context.pop(),
          ),
          title: state == null
              ? null
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      state.draft.context.affaireCode,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'visites.save.${state.saveStatus.name}'.tr(),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
          actions: [
            IconButton(
              tooltip: 'visites.pdf'.tr(),
              icon: const Icon(Icons.picture_as_pdf_outlined),
              onPressed: () async {
                await _controller.flush();
                if (!context.mounted) return;
                ref.invalidate(visitePdfProvider(widget.localId));
                await context.push(AppRoutes.visitePdf(widget.localId));
              },
            ),
          ],
          bottom: state == null
              ? null
              : PreferredSize(
                  // Chips grow with the text scale (up to ×1.3).
                  preferredSize: Size.fromHeight(
                    MediaQuery.textScalerOf(context).scale(36) + 16,
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: DeSpace.md,
                      vertical: DeSpace.xs,
                    ),
                    child: Row(
                      children: [
                        for (final (i, t) in titles.indexed)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              end: DeSpace.sm,
                            ),
                            child: ChoiceChip(
                              label: Text('${i + 1}. $t'),
                              selected: state.step == i,
                              onSelected: (_) => _controller.goToStep(i),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
        ),
        body: DeAsyncBody<VisiteEditorState>(
          value: editor,
          onRetry: () => ref.invalidate(visiteEditorProvider(widget.localId)),
          data: (s) => VisiteStepView(state: s, localId: widget.localId),
        ),
        bottomNavigationBar: state == null
            ? null
            : DeBottomActionBar(
                children: [
                  Expanded(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: DeSpace.readableWidth,
                        ),
                        child: Row(
                          children: [
                            if (state.step > 0) ...[
                              Expanded(
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    minimumSize: const Size(
                                      0,
                                      kDeMinTouchTarget,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: DeSpace.md,
                                    ),
                                  ),
                                  onPressed: () =>
                                      _controller.goToStep(state.step - 1),
                                  child: Text('visites.previous'.tr()),
                                ),
                              ),
                              const SizedBox(width: DeSpace.md),
                            ],
                            Expanded(
                              child: state.step < visiteEditorStepCount - 1
                                  ? FilledButton(
                                      style: FilledButton.styleFrom(
                                        minimumSize: const Size(
                                          0,
                                          kDeMinTouchTarget,
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          vertical: DeSpace.md,
                                        ),
                                      ),
                                      onPressed: () =>
                                          _controller.goToStep(state.step + 1),
                                      child: Text('visites.next'.tr()),
                                    )
                                  : FilledButton(
                                      style: FilledButton.styleFrom(
                                        minimumSize: const Size(
                                          0,
                                          kDeMinTouchTarget,
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          vertical: DeSpace.md,
                                        ),
                                      ),
                                      onPressed: () async {
                                        await _controller.flush();
                                        if (context.mounted) context.pop();
                                      },
                                      child: Text('visites.finish'.tr()),
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (state.draft.isEditable) ...[
                    const SizedBox(width: DeSpace.md),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, kDeMinTouchTarget),
                        padding: const EdgeInsets.symmetric(
                          horizontal: DeSpace.lg,
                          vertical: DeSpace.md,
                        ),
                      ),
                      onPressed: state.saveStatus == VisiteSaveStatus.saving
                          ? null
                          : _save,
                      icon: const Icon(Icons.save_outlined),
                      label: Text('visites.save_button'.tr()),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
