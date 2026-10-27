import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/connectivity/connectivity_controller.dart';
import '../../../core/di/core_providers.dart';
import '../../../design_system/design_system.dart';
import '../../../core/config/app_info.dart';
import '../../auth/presentation/providers/session_controller.dart';
import 'sign_out.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  static const _languages = {
    'fr': 'Français',
    'ar': 'العربية',
    'en': 'English',
    'es': 'Español',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final engineer = ref.watch(sessionProvider).value;
    final online = ref.watch(connectivityProvider);
    final env = ref.watch(appEnvironmentProvider);
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('nav.profile'.tr())),
      body: DePageBody(
        children: [
          DeCard(
            child: Row(
              children: [
                DeInitialsAvatar(name: engineer?.fullName ?? '?', size: 56),
                const SizedBox(width: DeSpace.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(engineer?.fullName ?? '', style: text.titleMedium),
                      Text(
                        engineer?.matricule ?? '',
                        style: deMono(context, size: 13),
                      ),
                      const SizedBox(height: DeSpace.xs),
                      Text(
                        '${engineer?.role ?? ''} · ${engineer?.structure ?? ''}',
                        style: text.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: DeSpace.xxl),
          DeOverline('profile.language'.tr()),
          DeCard(
            padding: const EdgeInsets.symmetric(vertical: DeSpace.xs),
            child: RadioGroup<String>(
              groupValue: context.locale.languageCode,
              onChanged: (code) {
                if (code != null) context.setLocale(Locale(code));
              },
              child: Column(
                children: [
                  for (final entry in _languages.entries)
                    RadioListTile<String>(
                      value: entry.key,
                      title: Text(entry.value),
                    ),
                ],
              ),
            ),
          ),
          if (env.demoMode) ...[
            const SizedBox(height: DeSpace.xxl),
            DeOverline('profile.demo_tools'.tr()),
            DeCard(
              padding: const EdgeInsets.symmetric(vertical: DeSpace.xs),
              child: SwitchListTile(
                value: !online,
                onChanged: (offline) =>
                    ref.read(connectivityProvider.notifier).online = !offline,
                title: Text('profile.simulate_offline'.tr()),
                subtitle: Text(
                  'profile.simulate_offline_hint'.tr(),
                  style: text.bodySmall,
                ),
              ),
            ),
          ],
          const SizedBox(height: DeSpace.xxl),
          DeOverline('profile.about'.tr()),
          DeCard(
            child: Column(
              children: [
                DeKeyValue(label: 'profile.app'.tr(), value: 'app.name'.tr()),
                DeKeyValue(
                    label: 'profile.version'.tr(),
                    value: kAppVersion,
                    mono: true),
                DeKeyValue(
                  label: 'profile.environment'.tr(),
                  value: env.flavor.name,
                  mono: true,
                ),
                DeKeyValue(
                  label: 'profile.data_mode'.tr(),
                  value: env.demoMode
                      ? 'profile.data_mode_demo'.tr()
                      : 'profile.data_mode_live'.tr(),
                ),
              ],
            ),
          ),
          const SizedBox(height: DeSpace.xxl),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => confirmSignOut(context, ref),
            icon: const Icon(Icons.logout_rounded),
            label: Text('profile.sign_out'.tr()),
          ),
        ],
      ),
    );
  }
}
