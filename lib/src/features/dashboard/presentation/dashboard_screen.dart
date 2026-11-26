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
import '../../fiches/presentation/widgets/fiche_badges.dart' show relativeTime;
import '../../synchronization/presentation/sync_controller.dart';
import '../../visites/domain/entities/visite.dart';
import '../../visites/presentation/providers/visites_providers.dart';

/// Dashboard, laid out after the Dima_app home (visual reference only):
/// greeting, hero card, shortcut circles, statistic cards, affairs progress.
/// Every number comes from the app's own repositories.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visites = ref.watch(localVisitesProvider);
    return ColoredBox(
      color: DePalette.dashboardBackground,
      child: RefreshIndicator(
        onRefresh: () async {
          ref
            ..invalidate(localVisitesProvider)
            ..invalidate(affairesProvider);
        },
        child: DeAsyncBody<List<VisiteDraft>>(
          value: visites,
          onRetry: () => ref.invalidate(localVisitesProvider),
          data: (list) => _DashboardContent(visites: list),
        ),
      ),
    );
  }
}

class _DashboardContent extends ConsumerWidget {
  const _DashboardContent({required this.visites});

  /// Reports stored on this device for the signed-in engineer (SQLite).
  final List<VisiteDraft> visites;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final engineer = ref.watch(sessionProvider).value;
    final online = ref.watch(connectivityProvider);
    final overview = ref.watch(syncOverviewProvider);
    final affaires = ref.watch(affairesProvider).value ?? const <Affaire>[];

    int count(bool Function(VisiteDraft) test) => visites.where(test).length;
    final drafts = count((v) => v.status == VisiteStatus.brouillon);
    final validated = count((v) => v.isValidated);
    final rejected = count((v) => v.status == VisiteStatus.rejetee);
    final emergencies = count((v) => v.urgenceRef != null);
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
            onTap: () => context.push(AppRoutes.visiteNew),
          ),
          DeShortcut(
            label: 'fiche.emergency'.tr(),
            icon: IconsaxPlusBold.flash,
            color: DeKpiColors.shortcutDeepOrange,
            onTap: () => context.push(AppRoutes.visiteNew),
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
            title: 'dashboard.stat_validated'.tr(),
            value: '$validated',
            subtitle: 'dashboard.stat_validated_sub'.tr(),
            color: DeKpiColors.green,
            onTap: () => context.go(AppRoutes.fiches),
          ),
          DeStat(
            title: 'dashboard.stat_rejected'.tr(),
            value: '$rejected',
            subtitle: 'dashboard.stat_rejected_sub'.tr(),
            color: DeKpiColors.deepPurple,
            onTap: () => context.go(AppRoutes.fiches),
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
