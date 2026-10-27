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
    final counts = ref.watch(ficheCountByAffaireProvider);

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
      _AffairesCard(affaires: affaires, ficheCounts: counts, fiches: fiches),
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

/// Affairs with a progress bar: share of their sites that already have at
/// least one fiche on this device.
class _AffairesCard extends StatelessWidget {
  const _AffairesCard({
    required this.affaires,
    required this.ficheCounts,
    required this.fiches,
  });

  final List<Affaire> affaires;
  final Map<String, int> ficheCounts;
  final List<Fiche> fiches;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final sitesWithFiche = <String>{
      for (final f in fiches)
        if (f.context != null)
          '${f.context!.affaireCode}/${f.context!.siteCode}',
    };
    final totalSites = affaires.fold<int>(0, (sum, a) => sum + a.sites.length);

    return DeCard(
      padding: const EdgeInsets.fromLTRB(
        DeSpace.lg,
        DeSpace.lg,
        DeSpace.lg,
        DeSpace.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  'dashboard.affaires_title'.tr(),
                  style: text.titleSmall,
                ),
              ),
              const SizedBox(width: DeSpace.sm),
              // Expanded (not Flexible) so the text sits at the end of the
              // row on wide screens and wraps on small phones.
              Expanded(
                flex: 2,
                child: Text(
                  'dashboard.affaires_progress'.tr(
                    namedArgs: {
                      'done': '${sitesWithFiche.length}',
                      'total': '$totalSites',
                    },
                  ),
                  style: text.bodySmall,
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          const SizedBox(height: DeSpace.sm),
          if (affaires.isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: DeSpace.md),
              child: Text('affaires.no_results_message'.tr(),
                  style: text.bodySmall),
            )
          else
            for (final a in affaires)
              _AffaireRow(
                affaire: a,
                done: a.sites
                    .where(
                        (s) => sitesWithFiche.contains('${a.code}/${s.code}'))
                    .length,
                ficheCount: ficheCounts[a.code] ?? 0,
              ),
        ],
      ),
    );
  }
}

class _AffaireRow extends StatelessWidget {
  const _AffaireRow({
    required this.affaire,
    required this.done,
    required this.ficheCount,
  });

  final Affaire affaire;
  final int done;
  final int ficheCount;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final total = affaire.sites.length;
    return InkWell(
      onTap: () => context.go(AppRoutes.affaire(affaire.code)),
      borderRadius: DeRadius.smAll,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: DeSpace.md),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    affaire.title,
                    style:
                        text.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${affaire.code} · ${'affaires.sites_count'.tr(namedArgs: {
                          'n': '$total'
                        })}',
                    style: deMono(context),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: DeSpace.md),
            Expanded(
              flex: 2,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(
                  value: total == 0 ? 0 : done / total,
                  minHeight: 6,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
            SizedBox(
              width: 44,
              child: Text(
                '$ficheCount',
                textAlign: TextAlign.end,
                style: text.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
