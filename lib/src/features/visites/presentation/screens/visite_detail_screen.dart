import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/design_system.dart';
import '../../../../routing/app_routes.dart';
import '../../domain/entities/visite.dart';
import '../../domain/repositories/visites_repository.dart';
import '../../domain/rules/engineer_completeness.dart';
import '../../domain/rules/surface_calculator.dart';
import '../providers/visites_providers.dart';
import '../widgets/visite_badges.dart';
import '../widgets/visite_form_steps.dart';
import '../widgets/visite_urgence.dart';

class VisiteDetailScreen extends ConsumerWidget {
  const VisiteDetailScreen({super.key, required this.localId});

  final String localId;

  void _snack(BuildContext context, String message) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));

  Future<bool> _confirm(BuildContext context, String message) async =>
      await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          content: Text(message),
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
      ) ??
      false;

  Future<void> _send(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(visiteActionsProvider.notifier).send(localId);
      if (context.mounted) _snack(context, 'visites.sent'.tr());
    } on Object catch (e) {
      if (context.mounted) _snack(context, visiteErrorText(e));
    }
  }

  Future<void> _validate(BuildContext context, WidgetRef ref) async {
    if (!await _confirm(context, 'visites.validate_confirm'.tr())) return;
    try {
      final outcome = await ref
          .read(visiteActionsProvider.notifier)
          .requestValidation(localId);
      if (!context.mounted) return;
      switch (outcome) {
        case ValidationDone():
          _snack(context, 'visites.validated'.tr());
        case ValidationQueued():
          _snack(context, 'visites.validation_queued'.tr());
        case ValidationIncomplete(:final step):
          _snack(
            context,
            'visites.incomplete'.tr(
              namedArgs: {'step': visiteStepTitles()[editorStepOf(step)]},
            ),
          );
          await context.push(AppRoutes.visiteEdit(localId), extra: step);
      }
    } on Object catch (e) {
      if (context.mounted) _snack(context, visiteErrorText(e));
    }
  }

  Future<void> _delete(
      BuildContext context, WidgetRef ref, VisiteDraft d) async {
    final onServer = d.serverId != null;
    final message = onServer
        ? 'visites.delete_server_confirm'.tr()
        : 'visites.delete_local_confirm'.tr();
    if (!await _confirm(context, message)) return;
    try {
      final actions = ref.read(visiteActionsProvider.notifier);
      if (onServer) {
        await actions.deleteRemote(localId);
      } else {
        await actions.deleteLocal(localId);
      }
      if (context.mounted) context.pop();
    } on Object catch (e) {
      if (context.mounted) _snack(context, visiteErrorText(e));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visite = ref.watch(localVisiteProvider(localId));
    final busy = ref.watch(visiteActionsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('visites.detail_title'.tr()),
        actions: [
          IconButton(
            tooltip: 'visites.pdf'.tr(),
            icon: const Icon(Icons.picture_as_pdf_outlined),
            onPressed: () => context.push(AppRoutes.visitePdf(localId)),
          ),
        ],
      ),
      body: DeAsyncBody<VisiteDraft?>(
        value: visite,
        data: (d) {
          if (d == null) {
            return DeEmptyState(
              icon: Icons.search_off_rounded,
              title: 'visites.error_not_found'.tr(),
              message: '',
            );
          }
          final missing = EngineerCompleteness.firstMissing(d);
          final c = d.context;
          return DePageBody(
            children: [
              if (busy) const LinearProgressIndicator(),
              DeCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Wrap(
                      spacing: DeSpace.sm,
                      runSpacing: DeSpace.xs,
                      children: [
                        VisiteStatusPill(d.status),
                        VisiteSyncPill(d.syncState),
                        if (d.numeroVisite > 1)
                          DeStatusPill(label: 'V${d.numeroVisite}'),
                      ],
                    ),
                    const SizedBox(height: DeSpace.md),
                    Text(
                      c.affaireTitle ?? c.affaireCode,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: DeSpace.sm),
                    DeKeyValue(
                        label: 'visites.form.affaire'.tr(),
                        value: c.affaireCode,
                        mono: true),
                    DeKeyValue(
                        label: 'visites.form.site'.tr(),
                        value: c.siteCode,
                        mono: true),
                    if (c.clientName != null)
                      DeKeyValue(
                          label: 'visites.form.client'.tr(),
                          value: c.clientName!),
                    DeKeyValue(
                      label: 'visites.form.surface_totale'.tr(),
                      value:
                          '${SurfaceCalculator.format(SurfaceCalculator.totalSurface(d.blocs))} m²',
                    ),
                    DeKeyValue(
                      label: 'visites.form.presences_count'.tr(),
                      value: '${d.presences.length}',
                    ),
                  ],
                ),
              ),
              if (d.urgenceRef != null) ...[
                const SizedBox(height: DeSpace.md),
                VisiteUrgenceBanner(draft: d),
              ],
              if (d.syncError != null) ...[
                const SizedBox(height: DeSpace.md),
                DeInfoBanner(
                  tone: DeToneKind.danger,
                  icon: Icons.cloud_off_outlined,
                  message: visiteErrorText(d.syncError!),
                ),
              ],
              if (d.status == VisiteStatus.rejetee &&
                  (d.commentairesDirecteur ?? '').isNotEmpty) ...[
                const SizedBox(height: DeSpace.md),
                DeInfoBanner(
                  tone: DeToneKind.warning,
                  icon: Icons.comment_outlined,
                  message: '${'visites.director_comment'.tr()} '
                      '${d.commentairesDirecteur}',
                ),
              ],
              const SizedBox(height: DeSpace.md),
              DeInfoBanner(
                tone: missing == null ? DeToneKind.success : DeToneKind.info,
                icon: missing == null
                    ? Icons.task_alt_rounded
                    : Icons.pending_actions_outlined,
                message: missing == null
                    ? 'visites.complete'.tr()
                    : 'visites.incomplete'.tr(
                        namedArgs: {
                          'step': visiteStepTitles()[editorStepOf(missing)],
                        },
                      ),
              ),
              const SizedBox(height: DeSpace.lg),
              if (d.isEditable)
                FilledButton.icon(
                  onPressed: () => context.push(AppRoutes.visiteEdit(localId)),
                  icon: const Icon(Icons.edit_note_rounded),
                  label: Text('visites.edit'.tr()),
                )
              else
                OutlinedButton.icon(
                  onPressed: () => context.push(AppRoutes.visiteEdit(localId)),
                  icon: const Icon(Icons.visibility_outlined),
                  label: Text('visites.view'.tr()),
                ),
              const SizedBox(height: DeSpace.sm),
              if (d.isEditable && d.hasUnsentChanges && !d.needsAffaireLink)
                OutlinedButton.icon(
                  onPressed: busy ? null : () => _send(context, ref),
                  icon: const Icon(Icons.cloud_upload_outlined),
                  label: Text('visites.send'.tr()),
                ),
              if (d.isEditable) ...[
                const SizedBox(height: DeSpace.sm),
                OutlinedButton.icon(
                  onPressed: busy ? null : () => _validate(context, ref),
                  icon: const Icon(Icons.verified_outlined),
                  label: Text('visites.validate'.tr()),
                ),
              ],
              const SizedBox(height: DeSpace.sm),
              OutlinedButton.icon(
                onPressed: () => context.push(AppRoutes.visitePdf(localId)),
                icon: const Icon(Icons.picture_as_pdf_outlined),
                label: Text('visites.pdf'.tr()),
              ),
              if (d.status == VisiteStatus.brouillon) ...[
                const SizedBox(height: DeSpace.xl),
                TextButton.icon(
                  onPressed: busy ? null : () => _delete(context, ref, d),
                  icon: const Icon(Icons.delete_outline_rounded),
                  label: Text('visites.delete'.tr()),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
