import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../core/connectivity/connectivity_controller.dart';
import '../../../design_system/design_system.dart';
import '../../../routing/app_routes.dart';
import '../../affaires/domain/entities/affaire.dart';
import '../../affaires/presentation/providers/affaires_providers.dart';
import '../../auth/presentation/providers/session_controller.dart';
import '../../fiches/domain/entities/fiche.dart';
import '../../fiches/presentation/providers/fiches_providers.dart';
import '../../fiches/presentation/widgets/fiche_badges.dart';
import '../../fiches/presentation/widgets/new_fiche_sheet.dart';
import '../../synchronization/domain/sync_overview.dart';
import '../../synchronization/presentation/sync_controller.dart';

/// Dashboard, laid out after the Dima_app home (visual reference only):
/// greeting, hero card, shortcut circles, statistic cards, affairs progress.
/// Every number comes from the app's own repositories.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fiches = ref.watch(fichesProvider);
    return ColoredBox(
      color: DePalette.dashboardBackground,
      child: RefreshIndicator(
        onRefresh: () async {
          ref
            ..invalidate(fichesProvider)
            ..invalidate(affairesProvider);
        },
        child: DeAsyncBody<List<Fiche>>(
          value: fiches,
          onRetry: () => ref.invalidate(fichesProvider),
          data: (list) => _DashboardContent(fiches: list),
        ),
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
    final affaires = ref.watch(affairesProvider).value ?? const <Affaire>[];

    int count(bool Function(Fiche) test) => fiches.where(test).length;
    final drafts = count((f) => f.status == FicheStatus.draft);
    final synced = count((f) => f.syncState == FicheSyncState.synced);
    final emergencies = count((f) => f.isEmergency && f.context == null);
    final pad = context.isCompact ? DeSpace.pagePhone : DeSpace.pageWide;

    final children = <Widget>[
      Text(
        'dashboard.greeting'.tr(namedArgs: {'name': engineer?.fullName ?? ''}),
        style: text.titleLarge?.copyWith(
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
      if (!online)
        DeInfoBanner(
          tone: DeToneKind.warning,
          icon: Icons.cloud_off_rounded,
          title: 'sync.offline'.tr(),
          message: 'dashboard.offline_message'.tr(),
        ),
      _SyncHeroCard(
        pending: overview.pendingCount,
        failed: overview.failedCount,
        lastSync: overview.lastSyncAt,
      ),
      DeShortcutCircles(
        items: [
          DeShortcut(
            label: 'nav.affaires'.tr(),
            icon: IconsaxPlusBold.folder_2,
            color: DeKpiColors.shortcutGreen,
            onTap: () => context.go(AppRoutes.affaires),
          ),
          DeShortcut(
            label: 'fiche.new_short'.tr(),
            icon: IconsaxPlusBold.document_text,
            color: DeKpiColors.shortcutPurple,
            onTap: () => showNewFicheSheet(context),
          ),
          DeShortcut(
            label: 'fiche.emergency'.tr(),
            icon: IconsaxPlusBold.flash,
            color: DeKpiColors.shortcutDeepOrange,
            onTap: () => context.push(AppRoutes.emergencyFiche),
          ),
          DeShortcut(
            label: 'nav.sync'.tr(),
            icon: IconsaxPlusBold.refresh_2,
            color: DeKpiColors.shortcutOrange,
            onTap: () => context.go(AppRoutes.sync),
          ),
        ],
      ),
      DeStatGrid(
        stats: [
          DeStat(
            title: 'dashboard.stat_drafts'.tr(),
            value: '$drafts',
            subtitle: 'dashboard.stat_drafts_sub'.tr(),
            color: DeKpiColors.orange,
            onTap: () => context.go(AppRoutes.fiches),
          ),
          DeStat(
            title: 'dashboard.stat_pending'.tr(),
            value: '${overview.pendingCount}',
            subtitle: 'dashboard.stat_pending_sub'.tr(),
            color: DeKpiColors.green,
            onTap: () => context.go(AppRoutes.sync),
          ),
          DeStat(
            title: 'dashboard.stat_synced'.tr(),
            value: '$synced',
            subtitle: 'dashboard.stat_synced_sub'.tr(),
            color: DeKpiColors.teal,
            onTap: () => context.go(AppRoutes.sync),
          ),
          DeStat(
            title: 'dashboard.stat_failed'.tr(),
            value: '${overview.failedCount}',
            subtitle: 'dashboard.stat_failed_sub'.tr(),
            color: DeKpiColors.red,
            onTap: () => context.go(AppRoutes.sync),
          ),
          DeStat(
            title: 'dashboard.stat_affaires'.tr(),
            value: '${affaires.length}',
            subtitle: 'dashboard.stat_affaires_sub'.tr(),
            color: DeKpiColors.blue,
            onTap: () => context.go(AppRoutes.affaires),
          ),
          DeStat(
            title: 'dashboard.stat_emergency'.tr(),
            value: '$emergencies',
            subtitle: 'dashboard.stat_emergency_sub'.tr(),
            color: DeKpiColors.indigo,
            onTap: () => context.go(AppRoutes.fiches),
          ),
        ],
      ),
      _LastSyncCard(
        last: overview.history.isEmpty ? null : overview.history.first,
        pending: overview.pendingCount + overview.failedCount,
      ),
    ];

    return ListView(
      padding: EdgeInsets.fromLTRB(pad, DeSpace.md, pad, DeSpace.xxxl),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  if (i > 0) const SizedBox(height: DeSpace.lg),
                  children[i],
                ],
              ],
            ),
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
                ? IconsaxPlusBold.cloud_change
                : IconsaxPlusBold.document_upload,
            tone: failed > 0
                ? DeToneKind.danger
                : (upToDate ? DeToneKind.success : DeToneKind.info),
          ),
          const SizedBox(width: DeSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DeOverline('nav.sync'.tr()),
                Text(
                  upToDate
                      ? 'sync.up_to_date'.tr()
                      : 'dashboard.sync_to_do'.tr(
                          namedArgs: {'n': '${pending + failed}'},
                        ),
                  style: text.titleMedium,
                ),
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

/// Statistics of the last synchronization run: when, sent, failed, and what
/// is still waiting. Simulated (demo) runs are labelled as such.
class _LastSyncCard extends StatelessWidget {
  const _LastSyncCard({required this.last, required this.pending});

  final SyncRunRecord? last;
  final int pending;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final run = last;
    final when = run == null
        ? 'sync.never'.tr()
        : '${relativeTime(context, run.finishedAt)} · '
            '${DateFormat.yMMMd(context.locale.toLanguageTag()).add_Hm().format(run.finishedAt)}';

    return DeCard(
      onTap: () => context.go(AppRoutes.sync),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const DeIconTile(
                icon: IconsaxPlusBold.refresh_2,
                tone: DeToneKind.info,
                size: 40,
              ),
              const SizedBox(width: DeSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'dashboard.last_sync_title'.tr(),
                      style: text.titleSmall,
                    ),
                    Text(when, style: text.bodySmall),
                  ],
                ),
              ),
              if (run != null && run.simulated)
                DeDemoTag('sync.simulated_tag'.tr()),
            ],
          ),
          const SizedBox(height: DeSpace.lg),
          Row(
            children: [
              _MiniStat(
                value: run?.sent ?? 0,
                label: 'dashboard.last_sync_sent'.tr(),
                color: DeKpiColors.green,
              ),
              _MiniStat(
                value: run?.failed ?? 0,
                label: 'dashboard.last_sync_failed'.tr(),
                color: DeKpiColors.red,
              ),
              _MiniStat(
                value: pending,
                label: 'dashboard.last_sync_waiting'.tr(),
                color: DeKpiColors.orange,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({
    required this.value,
    required this.label,
    required this.color,
  });

  final int value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Semantics(
        label: '$label: $value',
        excludeSemantics: true,
        child: Container(
          margin: const EdgeInsetsDirectional.only(end: DeSpace.sm),
          padding: const EdgeInsets.symmetric(
            horizontal: DeSpace.md,
            vertical: DeSpace.md,
          ),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.08),
            borderRadius: DeRadius.controlAll,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$value',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
