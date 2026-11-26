import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../core/connectivity/connectivity_controller.dart';
import '../design_system/design_system.dart';
import '../features/auth/presentation/providers/session_controller.dart';
import '../features/profile/presentation/account_drawer.dart';
import '../features/synchronization/presentation/sync_controller.dart';
import 'app_routes.dart';

class _Destination {
  const _Destination(this.labelKey, this.icon, this.selectedIcon);

  final String labelKey;
  final IconData icon;
  final IconData selectedIcon;
}

/// The four main destinations (shell branches, in order).
const _destinations = [
  _Destination(
    'nav.dashboard',
    IconsaxPlusLinear.home_2,
    IconsaxPlusBold.home_2,
  ),
  _Destination(
    'nav.affaires',
    IconsaxPlusLinear.folder_2,
    IconsaxPlusBold.folder_2,
  ),
  _Destination(
    'nav.fiches',
    IconsaxPlusLinear.document_text,
    IconsaxPlusBold.document_text,
  ),
  _Destination(
    'nav.sync',
    IconsaxPlusLinear.refresh_2,
    IconsaxPlusBold.refresh_2,
  ),
];

/// Branch drawn as the filled accent circle (Dima-style emphasis). It used to
/// be a separate "new fiche" action; creation now lives on the Fiches page
/// (FAB) and the dashboard shortcuts, so the Fiches tab carries the circle.
const _emphasizedBranch = 2;

/// Branch whose item shows the pending-sync badge.
const _syncBranch = 3;

/// Shared navigation shell (visual reference: Dima_app): menu ring button
/// opening the left drawer, Dima-style bottom bar on every screen size.
/// Tab state is preserved by the `StatefulShellRoute.indexedStack`.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _goBranch(int branch) => navigationShell.goBranch(
        branch,
        initialLocation: branch == navigationShell.currentIndex,
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pending = ref.watch(syncOverviewProvider).queue.length;
    final branch = navigationShell.currentIndex;

    final background = branch == 0
        ? DePalette.dashboardBackground
        : Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      backgroundColor: background,
      drawer: AccountDrawer(
        currentIndex: branch,
        onSelect: _goBranch,
        destinations: [
          for (final (i, d) in _destinations.indexed)
            DrawerDestination(
              label: d.labelKey.tr(),
              icon: d.icon,
              selectedIcon: d.selectedIcon,
              badgeCount: i == _syncBranch ? pending : 0,
            ),
        ],
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _ShellHeader(
              title: branch == 0 ? null : _destinations[branch].labelKey.tr(),
            ),
            Expanded(child: navigationShell),
          ],
        ),
      ),
      bottomNavigationBar: DeFloatingNavBar(
        // Bar slots are the shell branches: Accueil, Affaires, Fiches, Synchro.
        selectedIndex: branch,
        onSelected: _goBranch,
        items: [
          for (final (i, d) in _destinations.indexed)
            DeNavItem(
              label: d.labelKey.tr(),
              icon: d.icon,
              selectedIcon: d.selectedIcon,
              badgeCount: i == _syncBranch ? pending : 0,
              emphasized: i == _emphasizedBranch,
            ),
        ],
      ),
    );
  }
}

/// Header: menu ring (opens the drawer), page title on every tab except the
/// dashboard (which has its own greeting), and the global offline / sync
/// indicator when action is needed (hidden when up to date).
class _ShellHeader extends ConsumerWidget {
  const _ShellHeader({required this.title});

  final String? title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final compact = context.isCompact;
    final horizontal = compact ? DeSpace.pagePhone : DeSpace.pageWide;

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        horizontal - DeSpace.sm,
        DeSpace.md - 2,
        horizontal - DeSpace.xs,
        DeSpace.xs,
      ),
      child: Row(
        children: [
          DeMenuToggle(
            tooltip: 'drawer.menu'.tr(),
            onTap: () => Scaffold.of(context).openDrawer(),
          ),
          const SizedBox(width: DeSpace.md),
          Expanded(
            child: title == null
                ? const SizedBox.shrink()
                : Text(
                    title!,
                    style: Theme.of(context).textTheme.titleLarge,
                    overflow: TextOverflow.ellipsis,
                  ),
          ),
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
    final offlineSession =
        ref.watch(sessionProvider.select((s) => s.value?.offline ?? false));

    final status = switch ((online, overview)) {
      // "Se connecter hors ligne": nothing is sent until an online sign-in.
      _ when offlineSession => (
          'sync.offline_session'.tr(),
          DeToneKind.warning,
          Icons.wifi_off_rounded,
        ),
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
      _ => null,
    };

    if (status == null) return const SizedBox.shrink();
    final (label, tone, icon) = status;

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
