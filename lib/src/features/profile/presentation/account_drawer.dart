import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_info.dart';
import '../../../design_system/design_system.dart';
import '../../../routing/app_routes.dart';
import '../../auth/domain/entities/engineer.dart';
import '../../auth/presentation/providers/session_controller.dart';
import '../../fiches/presentation/widgets/new_fiche_sheet.dart';
import 'sign_out.dart';

/// Left-side drawer: account header, professional information bound to the
/// session, shortcuts (no duplicate of the bottom tabs), version, logout.
/// Fields absent from the session are hidden, never invented.
class AccountDrawer extends ConsumerWidget {
  const AccountDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final engineer = ref.watch(sessionProvider).value;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    /// Closes the drawer, then runs [action] with a context that outlives it.
    void closeThen(void Function(BuildContext rootContext) action) {
      final rootContext = Navigator.of(context, rootNavigator: true).context;
      Navigator.of(context).pop();
      action(rootContext);
    }

    return Drawer(
      width: 304,
      backgroundColor: scheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadiusDirectional.horizontal(
          end: Radius.circular(DeRadius.dialog),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Header(engineer: engineer),
            Divider(color: context.status.line),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  DeSpace.md,
                  DeSpace.lg,
                  DeSpace.md,
                  DeSpace.lg,
                ),
                children: [
                  if (engineer != null) ...[
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: DeSpace.sm,
                      ),
                      child: DeOverline('drawer.professional_info'.tr()),
                    ),
                    _InfoTile(
                      icon: Icons.work_outline_rounded,
                      label: 'drawer.function'.tr(),
                      value: engineer.role,
                    ),
                    _InfoTile(
                      icon: Icons.apartment_rounded,
                      label: 'drawer.structure'.tr(),
                      value: engineer.structure,
                    ),
                    _InfoTile(
                      icon: Icons.account_balance_outlined,
                      label: 'drawer.direction'.tr(),
                      value: engineer.direction,
                    ),
                    _InfoTile(
                      icon: Icons.badge_outlined,
                      label: 'drawer.matricule'.tr(),
                      value: engineer.matricule,
                      mono: true,
                    ),
                    const SizedBox(height: DeSpace.lg),
                  ],
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: DeSpace.sm,
                    ),
                    child: DeOverline('drawer.shortcuts'.tr()),
                  ),
                  _NavTile(
                    icon: Icons.note_add_outlined,
                    label: 'fiche.new'.tr(),
                    onTap: () => closeThen(showNewFicheSheet),
                  ),
                  _NavTile(
                    icon: Icons.bolt_rounded,
                    label: 'fiche.new_emergency'.tr(),
                    onTap: () => closeThen(
                      (c) => c.push(AppRoutes.emergencyFiche),
                    ),
                  ),
                  _NavTile(
                    icon: Icons.settings_outlined,
                    label: 'drawer.settings'.tr(),
                    onTap: () => closeThen((c) => c.push(AppRoutes.profile)),
                  ),
                ],
              ),
            ),
            Divider(color: context.status.line),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                DeSpace.md,
                DeSpace.sm,
                DeSpace.md,
                DeSpace.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _NavTile(
                    icon: Icons.logout_rounded,
                    label: 'profile.sign_out'.tr(),
                    danger: true,
                    // Dialog opens over the drawer: closing it first would
                    // dispose this widget's ref before the confirmation.
                    // On sign-out the router redirects to login.
                    onTap: () => confirmSignOut(context, ref),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: DeSpace.lg,
                      top: DeSpace.xs,
                    ),
                    child: Text(
                      'drawer.version'.tr(namedArgs: {'v': kAppVersion}),
                      style: text.labelSmall,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.engineer});

  final Engineer? engineer;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final e = engineer;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        DeSpace.xl,
        DeSpace.xl,
        DeSpace.xl,
        DeSpace.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: scheme.primary,
                  borderRadius: DeRadius.smAll,
                ),
                child: Text(
                  'D&E',
                  style: text.labelSmall?.copyWith(
                    color: scheme.onPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: DeSpace.sm),
              Expanded(
                child: Text(
                  'app.short_name'.tr(),
                  style: text.labelLarge,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: DeSpace.xl),
          DeInitialsAvatar(name: e?.fullName ?? '?', size: 56),
          const SizedBox(height: DeSpace.md),
          Text(e?.fullName ?? '—', style: text.titleMedium),
          if (e != null && e.role.trim().isNotEmpty)
            Text(e.role, style: text.bodySmall),
          if (e != null) ...[
            const SizedBox(height: DeSpace.xs),
            Text(e.matricule, style: deMono(context, size: 13)),
          ],
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    this.mono = false,
  });

  final IconData icon;
  final String label;
  final String? value;
  final bool mono;

  @override
  Widget build(BuildContext context) {
    final v = value?.trim();
    if (v == null || v.isEmpty) return const SizedBox.shrink();
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: DeSpace.sm,
        vertical: DeSpace.xs + 2,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 20,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: DeSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: text.labelSmall),
                Text(
                  v,
                  style: mono
                      ? deMono(context, size: 13, color: text.bodyMedium?.color)
                      : text.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = danger ? scheme.error : scheme.onSurface;
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        label,
        style: Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: color, fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
    );
  }
}
