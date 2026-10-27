import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/connectivity/connectivity_controller.dart';
import '../core/di/core_providers.dart';
import '../design_system/design_system.dart';
import '../features/profile/presentation/account_drawer.dart';
import '../features/synchronization/presentation/sync_controller.dart';
import 'app_routes.dart';

class _Destination {
  const _Destination(this.labelKey, this.icon, this.selectedIcon);

  final String labelKey;
  final IconData icon;
  final IconData selectedIcon;
}

const _destinations = [
  _Destination(
    'nav.dashboard',
    Icons.space_dashboard_outlined,
    Icons.space_dashboard_rounded,
  ),
  _Destination('nav.affaires', Icons.folder_outlined, Icons.folder_rounded),
  _Destination(
    'nav.fiches',
    Icons.assignment_outlined,
    Icons.assignment_rounded,
  ),
  _Destination('nav.sync', Icons.sync_outlined, Icons.sync_rounded),
];

/// Shared navigation shell for the four main destinations: rounded floating
/// bottom bar on every screen size, left account drawer, and a top bar with
/// the global offline / sync indicator. Tab state is preserved by the
/// `StatefulShellRoute.indexedStack` behind [navigationShell].
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _select(int index) => navigationShell.goBranch(
        index,
        initialLocation: index == navigationShell.currentIndex,
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pending = ref.watch(syncOverviewProvider).queue.length;
    final index = navigationShell.currentIndex;

    return Scaffold(
      drawer: const AccountDrawer(),
      drawerEnableOpenDragGesture: true,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _TopBar(title: _destinations[index].labelKey.tr()),
            Expanded(child: navigationShell),
          ],
        ),
      ),
      bottomNavigationBar: DeFloatingNavBar(
        selectedIndex: index,
        onSelected: _select,
        items: [
          for (final (i, d) in _destinations.indexed)
            DeNavItem(
              label: d.labelKey.tr(),
              icon: d.icon,
              selectedIcon: d.selectedIcon,
              badgeCount: i == 3 ? pending : 0,
            ),
        ],
      ),
    );
  }
}

class _TopBar extends ConsumerWidget {
  const _TopBar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final env = ref.watch(appEnvironmentProvider);
    final compact = context.isCompact;
    final pad = compact ? DeSpace.sm : DeSpace.xl;
    final tag = DeDemoTag(
      [
        if (!env.isProduction) env.flavor.name.toUpperCase(),
        if (env.demoMode) 'demo.tag'.tr(),
      ].join(' · '),
    );
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(pad, DeSpace.xs, pad, 0),
      child: Row(
        children: [
          IconButton(
            tooltip: 'drawer.menu'.tr(),
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: const Icon(Icons.menu_rounded),
          ),
          const SizedBox(width: DeSpace.xs),
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          // Non-production / demo builds are always visibly identified.
          // One combined tag so the bar fits phones at large text sizes.
          if (!env.isProduction || env.demoMode) ...[
            // Phones: Flexible so it can shrink at large text sizes.
            // Wider screens: plain width cap — a Flexible would take half of
            // the free space and push the tags to the middle of the bar.
            if (compact)
              Flexible(child: tag)
            else
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 220),
                child: tag,
              ),
            const SizedBox(width: DeSpace.sm),
          ],
          const SyncIndicator(),
        ],
      ),
    );
  }
}

/// Global connectivity + synchronization status, visible on every tab.
class SyncIndicator extends ConsumerWidget {
  const SyncIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final online = ref.watch(connectivityProvider);
    final overview = ref.watch(syncOverviewProvider);

    final (label, tone, icon) = switch ((online, overview)) {
      (false, _) => (
          'sync.offline'.tr(),
          DeToneKind.danger,
          Icons.cloud_off_rounded
        ),
      (_, final o) when o.isRunning => (
          'sync.running_short'.tr(),
          DeToneKind.info,
          Icons.sync_rounded,
        ),
      (_, final o) when o.failedCount > 0 => (
          'sync.failed_short'.tr(namedArgs: {'n': '${o.failedCount}'}),
          DeToneKind.danger,
          Icons.error_outline_rounded,
        ),
      (_, final o) when o.pendingCount > 0 => (
          'sync.pending_short'.tr(namedArgs: {'n': '${o.pendingCount}'}),
          DeToneKind.warning,
          Icons.schedule_rounded,
        ),
      _ => (
          'sync.up_to_date'.tr(),
          DeToneKind.success,
          Icons.cloud_done_outlined
        ),
    };

    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () => context.go(AppRoutes.sync),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: kDeMinTouchTarget),
          child: Center(
            child: DeStatusPill(label: label, tone: tone, icon: icon),
          ),
        ),
      ),
    );
  }
}
