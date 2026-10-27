import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../core/connectivity/connectivity_controller.dart';
import '../core/di/core_providers.dart';
import '../design_system/design_system.dart';
import '../features/fiches/presentation/widgets/new_fiche_sheet.dart';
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

/// Bottom-bar slot of the central "new fiche" action (between Affaires and
/// Fiches), drawn as the filled accent circle like the Dima reference.
const _centerSlot = 2;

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
    // Bar slots: [0 Accueil, 1 Affaires, 2 (+), 3 Fiches, 4 Synchro].
    int slotOf(int b) => b < _centerSlot ? b : b + 1;
    int? branchOf(int slot) =>
        slot == _centerSlot ? null : (slot < _centerSlot ? slot : slot - 1);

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
              badgeCount: i == 3 ? pending : 0,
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
        selectedIndex: slotOf(branch),
        onSelected: (slot) {
          final target = branchOf(slot);
          if (target == null) {
            showNewFicheSheet(context);
          } else {
            _goBranch(target);
          }
        },
        items: [
          for (var slot = 0; slot < _destinations.length + 1; slot++)
            if (slot == _centerSlot)
              DeNavItem(
                label: 'fiche.new_short'.tr(),
                icon: IconsaxPlusLinear.add,
                selectedIcon: IconsaxPlusLinear.add,
                emphasized: true,
              )
            else
              DeNavItem(
                label: _destinations[branchOf(slot)!].labelKey.tr(),
                icon: _destinations[branchOf(slot)!].icon,
                selectedIcon: _destinations[branchOf(slot)!].selectedIcon,
                badgeCount: branchOf(slot) == 3 ? pending : 0,
              ),
        ],
      ),
    );
  }
}

/// Header: menu ring (opens the drawer), page title on every tab except the
/// dashboard (which has its own greeting), environment tag and the global
/// offline / synchronization indicator.
class _ShellHeader extends ConsumerWidget {
  const _ShellHeader({required this.title});

  final String? title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final env = ref.watch(appEnvironmentProvider);
    final compact = context.isCompact;
    final horizontal = compact ? DeSpace.pagePhone : DeSpace.pageWide;
    final tag = DeDemoTag(
      [
        if (!env.isProduction) env.flavor.name.toUpperCase(),
        if (env.demoMode) 'demo.tag'.tr(),
      ].join(' · '),
    );
    final showTag = !env.isProduction || env.demoMode;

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
          if (showTag) ...[
            // Phones: Flexible so it can shrink at large text sizes.
            // Wider screens: plain width cap (a Flexible would claim half of
            // the free space and push the tags to the middle).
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
