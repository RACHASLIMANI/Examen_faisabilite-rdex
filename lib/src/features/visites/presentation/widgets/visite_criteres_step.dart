import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../design_system/design_system.dart';
import '../../domain/entities/visite.dart';
import '../../domain/repositories/visites_repository.dart';
import '../../domain/rules/engineer_completeness.dart';
import '../providers/visites_providers.dart';
import 'visite_badges.dart';
import 'visite_form_steps.dart';

/// End of the last editor step ("Perspectives"): completeness of every
/// step and the engineer validation. Section 5° (approval criteria) is
/// answered by the CDE director on the web and is not shown on mobile
/// (user decision 2026-11-12).
class VisiteValidationSection extends ConsumerWidget {
  const VisiteValidationSection({
    super.key,
    required this.state,
    required this.localId,
  });

  final VisiteEditorState state;
  final String localId;

  Future<void> _validate(BuildContext context, WidgetRef ref) async {
    final controller = ref.read(visiteEditorProvider(localId).notifier);
    await controller.flush();
    if (!context.mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        content: Text('visites.validate_confirm'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text('common.cancel'.tr()),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text('common.yes'.tr()),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final outcome =
          await ref.read(visiteActionsProvider.notifier).requestValidation(
                localId,
              );
      switch (outcome) {
        case ValidationDone():
          messenger.showSnackBar(
            SnackBar(content: Text('visites.validated'.tr())),
          );
        case ValidationQueued():
          messenger.showSnackBar(
            SnackBar(content: Text('visites.validation_queued'.tr())),
          );
        case ValidationIncomplete(:final step):
          controller.revealStep(step);
          messenger.showSnackBar(
            SnackBar(
              content: Text(
                'visites.incomplete'.tr(
                  namedArgs: {'step': visiteStepTitles()[editorStepOf(step)]},
                ),
              ),
            ),
          );
      }
    } on Object catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(visiteErrorText(e))));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = state.draft;
    final busy = ref.watch(visiteActionsProvider);
    final missing = EngineerCompleteness.missingSteps(d);
    final steps = visiteStepTitles();
    final rejection = d.commentairesDirecteur?.trim() ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // The director's answers (section 5°) stay on the web; only the
        // comment of a rejection is shown, since the engineer must act on it.
        if (d.status == VisiteStatus.rejetee && rejection.isNotEmpty) ...[
          DeInfoBanner(
            tone: DeToneKind.danger,
            icon: Icons.feedback_outlined,
            title: 'visites.criteres.commentaire'.tr(),
            message: rejection,
          ),
          const SizedBox(height: DeSpace.lg),
        ],
        DeCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DeOverline('visites.criteres.completeness'.tr()),
              for (final step in CompletenessStep.values)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    missing.contains(step)
                        ? Icons.radio_button_unchecked_rounded
                        : Icons.check_circle_rounded,
                    color: missing.contains(step)
                        ? Theme.of(context).colorScheme.error
                        : context.status.success.foreground,
                  ),
                  title: Text(steps[editorStepOf(step)]),
                  trailing: missing.contains(step)
                      ? TextButton(
                          onPressed: () => ref
                              .read(visiteEditorProvider(localId).notifier)
                              .revealStep(step),
                          child: Text('visites.criteres.complete_it'.tr()),
                        )
                      : null,
                ),
            ],
          ),
        ),
        const SizedBox(height: DeSpace.lg),
        if (d.isValidated)
          DeInfoBanner(
            tone: DeToneKind.success,
            icon: Icons.verified_rounded,
            message: 'visites.validated'.tr(),
          )
        else if (d.validationPending)
          DeInfoBanner(
            tone: DeToneKind.info,
            icon: Icons.schedule_send_rounded,
            message: 'visites.validation_queued'.tr(),
          )
        else if (d.isEditable)
          FilledButton.icon(
            onPressed: busy ? null : () => _validate(context, ref),
            icon: const Icon(Icons.verified_outlined),
            label: Text('visites.validate'.tr()),
          ),
      ],
    );
  }
}
