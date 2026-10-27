import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/connectivity/connectivity_controller.dart';
import '../../../core/di/core_providers.dart';
import '../../../design_system/design_system.dart';
import '../../../routing/app_routes.dart';
import '../../fiches/domain/entities/fiche.dart';
import '../../fiches/presentation/widgets/fiche_badges.dart';
import '../domain/sync_overview.dart';
import 'sync_controller.dart';

class SyncScreen extends ConsumerWidget {
  const SyncScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overview = ref.watch(syncOverviewProvider);
    final online = ref.watch(connectivityProvider);
    final demoMode = ref.watch(appEnvironmentProvider).demoMode;
    final text = Theme.of(context).textTheme;

    return DePageBody(
      children: [
        if (demoMode) ...[
          DeInfoBanner(
            tone: DeToneKind.warning,
            icon: Icons.science_outlined,
            title: 'sync.simulated_title'.tr(),
            message: 'sync.simulated_message'.tr(),
          ),
          const SizedBox(height: DeSpace.lg),
        ],
        if (!online) ...[
          DeInfoBanner(
            tone: DeToneKind.danger,
            icon: Icons.cloud_off_rounded,
            title: 'sync.offline'.tr(),
            message: 'sync.offline_message'.tr(),
          ),
          const SizedBox(height: DeSpace.lg),
        ],
        _HeroCard(overview: overview, online: online),
        const SizedBox(height: DeSpace.lg),
        DeResponsiveGrid(
          minItemWidth: 150,
          children: [
            _Metric(
              label: 'sync.metric_pending'.tr(),
              value: '${overview.pendingCount}',
              tone: DeToneKind.warning,
            ),
            _Metric(
              label: 'sync.metric_failed'.tr(),
              value: '${overview.failedCount}',
              tone: DeToneKind.danger,
            ),
            _Metric(
              label: 'sync.metric_last'.tr(),
              value: overview.lastSyncAt == null
                  ? '—'
                  : relativeTime(context, overview.lastSyncAt!),
              tone: DeToneKind.neutral,
            ),
          ],
        ),
        const SizedBox(height: DeSpace.xxl),
        DeOverline('sync.queue'.tr()),
        if (overview.queue.isEmpty)
          DeInfoBanner(
            tone: DeToneKind.success,
            icon: Icons.cloud_done_outlined,
            message: 'sync.queue_empty'.tr(),
          )
        else
          DeCard(
            padding: const EdgeInsets.symmetric(vertical: DeSpace.xs),
            child: Column(
              children: [
                for (final (i, fiche) in overview.queue.indexed) ...[
                  if (i > 0) Divider(color: context.status.line),
                  _QueueRow(fiche: fiche),
                ],
              ],
            ),
          ),
        const SizedBox(height: DeSpace.xxl),
        DeOverline('sync.history'.tr()),
        if (overview.history.isEmpty)
          Text('sync.never'.tr(), style: text.bodySmall)
        else
          for (final run in overview.history) _HistoryRow(run: run),
      ],
    );
  }
}

class _HeroCard extends ConsumerWidget {
  const _HeroCard({required this.overview, required this.online});

  final SyncOverview overview;
  final bool online;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final running = overview.isRunning;
    final todo = overview.queue.length;
    final progress = overview.total == 0 ? 0.0 : overview.done / overview.total;

    return DeCard(
      padding: const EdgeInsets.all(DeSpace.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              DeIconTile(
                icon: running
                    ? Icons.sync_rounded
                    : (todo == 0
                        ? Icons.cloud_done_outlined
                        : Icons.cloud_upload_outlined),
                tone: running
                    ? DeToneKind.info
                    : (todo == 0 ? DeToneKind.success : DeToneKind.warning),
              ),
              const SizedBox(width: DeSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      running
                          ? 'sync.running'.tr()
                          : todo == 0
                              ? 'sync.up_to_date'.tr()
                              : 'dashboard.sync_to_do'
                                  .tr(namedArgs: {'n': '$todo'}),
                      style: text.titleMedium,
                    ),
                    Text(
                      running
                          ? 'sync.progress'.tr(
                              namedArgs: {
                                'done': '${overview.done}',
                                'total': '${overview.total}',
                              },
                            )
                          : 'sync.hero_hint'.tr(),
                      style: text.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (running) ...[
            const SizedBox(height: DeSpace.lg),
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(value: progress, minHeight: 6),
            ),
          ],
          const SizedBox(height: DeSpace.lg),
          FilledButton.icon(
            onPressed: running || !online || todo == 0
                ? null
                : () => ref.read(syncControllerProvider.notifier).synchronize(),
            icon: running
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync_rounded),
            label: Text(
              running ? 'sync.running'.tr() : 'sync.start'.tr(),
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value, required this.tone});

  final String label;
  final String value;
  final DeToneKind tone;

  @override
  Widget build(BuildContext context) {
    final t = tone.resolve(context);
    final text = Theme.of(context).textTheme;
    return DeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: text.titleLarge?.copyWith(
              color: tone == DeToneKind.neutral ? null : t.foreground,
            ),
          ),
          const SizedBox(height: DeSpace.xxs),
          Text(label, style: text.bodySmall),
        ],
      ),
    );
  }
}

class _QueueRow extends StatelessWidget {
  const _QueueRow({required this.fiche});

  final Fiche fiche;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final title = fiche.isEmergency
        ? fiche.emergency!.locationDescription
        : fiche.context!.affaireTitle;
    return ListTile(
      onTap: () => context.go(AppRoutes.fiche(fiche.localId)),
      title: Text(title,
          style: text.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(fiche.reference, style: deMono(context)),
          if (fiche.syncError != null)
            Text(
              fiche.syncError!.tr(),
              style: text.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
        ],
      ),
      trailing: FicheSyncPill(fiche.syncState),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({required this.run});

  final SyncRunRecord run;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: DeSpace.sm),
      child: Row(
        children: [
          Icon(
            run.failed > 0
                ? Icons.error_outline_rounded
                : Icons.check_circle_outline,
            size: 20,
            color: run.failed > 0
                ? Theme.of(context).colorScheme.error
                : context.status.success.foreground,
          ),
          const SizedBox(width: DeSpace.md),
          Expanded(
            child: Text(
              'sync.history_row'.tr(
                namedArgs: {
                  'when': relativeTime(context, run.finishedAt),
                  'sent': '${run.sent}',
                  'failed': '${run.failed}',
                },
              ),
              style: text.bodySmall,
            ),
          ),
          if (run.simulated) DeDemoTag('sync.simulated_tag'.tr()),
        ],
      ),
    );
  }
}
