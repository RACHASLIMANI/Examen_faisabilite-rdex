import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/connectivity/connectivity_controller.dart';
import '../../../design_system/design_system.dart';
import '../../../routing/app_routes.dart';
import '../../auth/presentation/providers/session_controller.dart';
import '../../fiches/domain/entities/fiche.dart';
import '../../fiches/presentation/providers/fiches_providers.dart';
import '../../fiches/presentation/widgets/fiche_badges.dart';
import '../../fiches/presentation/widgets/fiche_card.dart';
import '../../fiches/presentation/widgets/new_fiche_sheet.dart';
import '../../synchronization/presentation/sync_controller.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fiches = ref.watch(fichesProvider);
    return RefreshIndicator(
      onRefresh: () async => ref.invalidate(fichesProvider),
      child: DeAsyncBody<List<Fiche>>(
        value: fiches,
        onRetry: () => ref.invalidate(fichesProvider),
        data: (list) => _DashboardContent(fiches: list),
      ),
    );
  }
}

class _DashboardContent extends ConsumerWidget {
  const _DashboardContent({required this.fiches});

  final List<Fiche> fiches;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final engineer = ref.watch(sessionProvider).value;
    final online = ref.watch(connectivityProvider);
    final overview = ref.watch(syncOverviewProvider);

    int count(bool Function(Fiche) test) => fiches.where(test).length;
    final drafts = count((f) => f.status == FicheStatus.draft);
    final synced = count((f) => f.syncState == FicheSyncState.synced);
    final recent = fiches.take(3).toList();

    return DePageBody(
      maxWidth: 1100,
      children: [
        Text(
          'dashboard.greeting'.tr(
            namedArgs: {'name': engineer?.fullName ?? ''},
          ),
          style: text.headlineSmall,
        ),
        const SizedBox(height: DeSpace.xs),
        Text(
          'dashboard.subtitle'.tr(),
          style: text.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: DeSpace.xl),
        if (!online) ...[
          DeInfoBanner(
            tone: DeToneKind.warning,
            icon: Icons.cloud_off_rounded,
            title: 'sync.offline'.tr(),
            message: 'dashboard.offline_message'.tr(),
          ),
          const SizedBox(height: DeSpace.lg),
        ],
        _SyncHeroCard(
          pending: overview.pendingCount,
          failed: overview.failedCount,
          lastSync: overview.lastSyncAt,
        ),
        const SizedBox(height: DeSpace.xxl),
        DeOverline('dashboard.quick_actions'.tr()),
        DeResponsiveGrid(
          minItemWidth: 200,
          children: [
            _ActionTile(
              icon: Icons.note_add_outlined,
              label: 'fiche.new'.tr(),
              tone: DeToneKind.info,
              onTap: () => showNewFicheSheet(context),
            ),
            _ActionTile(
              icon: Icons.bolt_rounded,
              label: 'fiche.new_emergency'.tr(),
              tone: DeToneKind.danger,
              onTap: () => context.push(AppRoutes.emergencyFiche),
            ),
            _ActionTile(
              icon: Icons.folder_open_outlined,
              label: 'dashboard.browse_affaires'.tr(),
              tone: DeToneKind.neutral,
              onTap: () => context.go(AppRoutes.affaires),
            ),
          ],
        ),
        const SizedBox(height: DeSpace.xxl),
        DeOverline('dashboard.overview'.tr()),
        DeResponsiveGrid(
          minItemWidth: 160,
          children: [
            _KpiTile(
              label: 'dashboard.kpi_drafts'.tr(),
              value: drafts,
              icon: Icons.edit_note_rounded,
              tone: DeToneKind.neutral,
            ),
            _KpiTile(
              label: 'dashboard.kpi_pending'.tr(),
              value: overview.pendingCount,
              icon: Icons.schedule_rounded,
              tone: DeToneKind.warning,
            ),
            _KpiTile(
              label: 'dashboard.kpi_failed'.tr(),
              value: overview.failedCount,
              icon: Icons.error_outline_rounded,
              tone: DeToneKind.danger,
            ),
            _KpiTile(
              label: 'dashboard.kpi_synced'.tr(),
              value: synced,
              icon: Icons.cloud_done_outlined,
              tone: DeToneKind.success,
            ),
          ],
        ),
        const SizedBox(height: DeSpace.xxl),
        DeOverline(
          'dashboard.recent'.tr(),
          trailing: TextButton(
            onPressed: () => context.go(AppRoutes.fiches),
            child: Text('common.see_all'.tr()),
          ),
        ),
        if (recent.isEmpty)
          DeEmptyState(
            icon: Icons.assignment_outlined,
            title: 'fiches.empty_title'.tr(),
            message: 'fiches.empty_message'.tr(),
          )
        else
          for (final fiche in recent)
            Padding(
              padding: const EdgeInsets.only(bottom: DeSpace.sm),
              child: FicheCard(
                fiche: fiche,
                onTap: () => context.go(AppRoutes.fiche(fiche.localId)),
              ),
            ),
      ],
    );
  }
}

class _SyncHeroCard extends StatelessWidget {
  const _SyncHeroCard({
    required this.pending,
    required this.failed,
    required this.lastSync,
  });

  final int pending;
  final int failed;
  final DateTime? lastSync;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final upToDate = pending == 0 && failed == 0;
    return DeCard(
      onTap: () => context.go(AppRoutes.sync),
      child: Row(
        children: [
          DeIconTile(
            icon: upToDate
                ? Icons.cloud_done_outlined
                : Icons.cloud_upload_outlined,
            tone: failed > 0
                ? DeToneKind.danger
                : (upToDate ? DeToneKind.success : DeToneKind.warning),
          ),
          const SizedBox(width: DeSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  upToDate
                      ? 'sync.up_to_date'.tr()
                      : 'dashboard.sync_to_do'.tr(
                          namedArgs: {'n': '${pending + failed}'},
                        ),
                  style: text.titleSmall,
                ),
                const SizedBox(height: DeSpace.xxs),
                Text(
                  lastSync == null
                      ? 'sync.never'.tr()
                      : 'sync.last'.tr(
                          namedArgs: {'when': relativeTime(context, lastSync!)},
                        ),
                  style: text.bodySmall,
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.label,
    required this.tone,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final DeToneKind tone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DeCard(
      onTap: onTap,
      padding: const EdgeInsets.all(DeSpace.md),
      child: Row(
        children: [
          DeIconTile(icon: icon, tone: tone, size: 40),
          const SizedBox(width: DeSpace.md),
          Expanded(
            child: Text(label, style: Theme.of(context).textTheme.titleSmall),
          ),
        ],
      ),
    );
  }
}

class _KpiTile extends StatelessWidget {
  const _KpiTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.tone,
  });

  final String label;
  final int value;
  final IconData icon;
  final DeToneKind tone;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Semantics(
      label: '$label: $value',
      excludeSemantics: true,
      child: DeCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DeIconTile(icon: icon, tone: tone, size: 36),
            const SizedBox(height: DeSpace.md),
            Text(
              '$value',
              style: text.displaySmall?.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(height: DeSpace.xxs),
            Text(label, style: text.bodySmall),
          ],
        ),
      ),
    );
  }
}
