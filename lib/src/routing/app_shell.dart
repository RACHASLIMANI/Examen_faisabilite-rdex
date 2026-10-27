import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/connectivity/connectivity_controller.dart';
import '../core/di/core_providers.dart';
import '../design_system/design_system.dart';
import '../features/auth/presentation/providers/session_controller.dart';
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
      'nav.dashboard', Icons.space_dashboard_outlined, Icons.space_dashboard),
  _Destination('nav.affaires', Icons.folder_outlined, Icons.folder),
  _Destination('nav.fiches', Icons.assignment_outlined, Icons.assignment),
  _Destination('nav.sync', Icons.sync_outlined, Icons.sync),
];

/// Adaptive navigation: bottom bar (compact), rail (medium), extended rail
/// (expanded). The top bar carries the global offline / sync indicator.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _select(int index) => navigationShell.goBranch(
        index,
        initialLocation: index == navigationShell.currentIndex,
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = context.windowSize;
    final pending = ref.watch(syncOverviewProvider).queue.length;
    final body = Column(
      children: [
        _TopBar(
            title: _destinations[navigationShell.currentIndex].labelKey.tr()),
        Expanded(child: navigationShell),
      ],
    );

    Widget icon(int i, {required bool selected}) {
      final data =
          selected ? _destinations[i].selectedIcon : _destinations[i].icon;
      return i == 3 && pending > 0
          ? Badge.count(count: pending, child: Icon(data))
          : Icon(data);
    }

    if (size == DeWindowSize.compact) {
      return Scaffold(
        body: SafeArea(bottom: false, child: body),
        bottomNavigationBar: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: _select,
          destinations: [
            for (var i = 0; i < _destinations.length; i++)
              NavigationDestination(
                icon: icon(i, selected: false),
                selectedIcon: icon(i, selected: true),
                label: _destinations[i].labelKey.tr(),
              ),
          ],
        ),
      );
    }

    final extended = size == DeWindowSize.expanded;
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            NavigationRail(
              extended: extended,
              minExtendedWidth: 232,
              labelType: extended
                  ? NavigationRailLabelType.none
                  : NavigationRailLabelType.all,
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: _select,
              leading: Padding(
                padding: const EdgeInsets.symmetric(vertical: DeSpace.md),
                child: _Brand(extended: extended),
              ),
              destinations: [
                for (var i = 0; i < _destinations.length; i++)
                  NavigationRailDestination(
                    icon: icon(i, selected: false),
                    selectedIcon: icon(i, selected: true),
                    label: Text(_destinations[i].labelKey.tr()),
                  ),
              ],
            ),
            VerticalDivider(width: 1, color: context.status.line),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand({required this.extended});

  final bool extended;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final mark = Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: DeRadius.controlAll,
      ),
      child: Text(
        'D&E',
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: scheme.onPrimary,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
    if (!extended) return mark;
    return SizedBox(
      width: 200,
      child: Row(
        children: [
          mark,
          const SizedBox(width: DeSpace.md),
          Expanded(
            child: Text(
              'app.short_name'.tr(),
              style: Theme.of(context).textTheme.titleSmall,
            ),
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
    final engineer = ref.watch(sessionProvider).value;
    final env = ref.watch(appEnvironmentProvider);
    final pad = context.isCompact ? DeSpace.pagePhone : DeSpace.pageWide;
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(pad, DeSpace.sm, pad - 4, 0),
      child: Row(
        children: [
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
            Flexible(
              child: DeDemoTag(
                [
                  if (!env.isProduction) env.flavor.name.toUpperCase(),
                  if (env.demoMode) 'demo.tag'.tr(),
                ].join(' · '),
              ),
            ),
            const SizedBox(width: DeSpace.sm),
          ],
          const SyncIndicator(),
          IconButton(
            tooltip: 'nav.profile'.tr(),
            onPressed: () => context.push(AppRoutes.profile),
            icon: DeInitialsAvatar(name: engineer?.fullName ?? '?', size: 34),
          ),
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
