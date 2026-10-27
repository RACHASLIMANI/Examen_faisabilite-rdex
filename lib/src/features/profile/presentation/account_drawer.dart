import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../core/config/app_info.dart';
import '../../../design_system/design_system.dart';
import '../../../routing/app_routes.dart';
import '../../auth/domain/entities/engineer.dart';
import '../../auth/presentation/providers/session_controller.dart';
import 'sign_out.dart';

/// A drawer destination (same targets as the bottom bar).
class DrawerDestination {
  const DrawerDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    this.badgeCount = 0,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final int badgeCount;
}

/// Left drawer after the Dima_app reference: account header (blue initials
/// avatar + identity), the main destinations, settings, and a red sign-out
/// at the bottom. Identity fields come from the session; missing ones are
/// hidden, never invented.
class AccountDrawer extends ConsumerWidget {
  const AccountDrawer({
    super.key,
    required this.destinations,
    required this.currentIndex,
    required this.onSelect,
  });

  final List<DrawerDestination> destinations;
  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final engineer = ref.watch(sessionProvider).value;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final tileShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(DeRadius.control),
    );

    return Drawer(
      backgroundColor: scheme.surface,
      width: 296,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (engineer != null) _AccountHeader(engineer: engineer),
            Divider(height: 1, color: context.status.line),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: DeSpace.sm),
                children: [
                  for (var i = 0; i < destinations.length; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: DeSpace.md,
                        vertical: 2,
                      ),
                      child: ListTile(
                        selected: i == currentIndex,
                        selectedColor: scheme.primary,
                        selectedTileColor: scheme.primaryContainer,
                        shape: tileShape,
                        leading: Icon(
                          i == currentIndex
                              ? destinations[i].selectedIcon
                              : destinations[i].icon,
                        ),
                        title: Text(
                          destinations[i].label,
                          style: text.titleSmall?.copyWith(
                            color: i == currentIndex
                                ? scheme.primary
                                : scheme.onSurface,
                          ),
                        ),
                        trailing: destinations[i].badgeCount > 0
                            ? Badge(
                                label: Text('${destinations[i].badgeCount}'),
                                backgroundColor: DePalette.wood,
                              )
                            : null,
                        onTap: () {
                          Navigator.of(context).pop();
                          onSelect(i);
                        },
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: DeSpace.md,
                      vertical: 2,
                    ),
                    child: ListTile(
                      shape: tileShape,
                      leading: const Icon(IconsaxPlusLinear.setting_2),
                      title: Text(
                        'drawer.settings'.tr(),
                        style: text.titleSmall,
                      ),
                      onTap: () {
                        final router = GoRouter.of(context);
                        Navigator.of(context).pop();
                        router.push(AppRoutes.profile);
                      },
                    ),
                  ),
                ],
              ),
            ),
            if (engineer != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  DeSpace.md,
                  0,
                  DeSpace.md,
                  DeSpace.xs,
                ),
                child: ListTile(
                  shape: tileShape,
                  leading: Icon(Icons.logout_rounded, color: scheme.error),
                  title: Text(
                    'profile.sign_out'.tr(),
                    style: TextStyle(
                      color: scheme.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  // Dialog opens over the drawer: closing it first would
                  // dispose this widget's ref before the confirmation.
                  // On sign-out the router redirects to login.
                  onTap: () => confirmSignOut(context, ref),
                ),
              ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                DeSpace.xxl + DeSpace.sm,
                0,
                DeSpace.lg,
                DeSpace.md,
              ),
              child: Text(
                'drawer.version'.tr(namedArgs: {'v': kAppVersion}),
                style: text.labelSmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountHeader extends StatelessWidget {
  const _AccountHeader({required this.engineer});

  final Engineer engineer;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    Widget? line(String? value) {
      final v = value?.trim();
      if (v == null || v.isEmpty) return null;
      return Padding(
        padding: const EdgeInsets.only(top: DeSpace.xxs),
        child: Text(
          v,
          style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      );
    }

    final details = [
      line(engineer.role),
      line(engineer.structure),
      line(engineer.direction),
    ].whereType<Widget>();

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        DeSpace.lg,
        DeSpace.xl,
        DeSpace.lg,
        DeSpace.lg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DeInitialsAvatar(name: engineer.fullName, size: 48, brand: true),
          const SizedBox(width: DeSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  engineer.fullName,
                  style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                ...details,
                const SizedBox(height: DeSpace.sm),
                Text(
                  'drawer.matricule'.tr(),
                  style: text.labelSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  engineer.matricule,
                  style: deMono(
                    context,
                    size: 14,
                    color: scheme.onSurface,
                  ).copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
