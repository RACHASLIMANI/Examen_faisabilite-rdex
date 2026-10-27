import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/presentation/providers/session_controller.dart';
import '../../synchronization/presentation/sync_controller.dart';

/// Confirms, then signs out through the session controller. Warns when
/// fiches are still waiting for synchronization (they stay on the device).
Future<void> confirmSignOut(BuildContext context, WidgetRef ref) async {
  final unsynced = ref.read(syncOverviewProvider).queue.length;
  final scheme = Theme.of(context).colorScheme;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text('profile.sign_out_title'.tr()),
      content: Text(
        unsynced > 0
            ? 'profile.sign_out_unsynced'.tr(namedArgs: {'n': '$unsynced'})
            : 'profile.sign_out_message'.tr(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text('common.cancel'.tr()),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: scheme.error,
            foregroundColor: scheme.onError,
          ),
          onPressed: () => Navigator.pop(dialogContext, true),
          child: Text('profile.sign_out'.tr()),
        ),
      ],
    ),
  );
  if (confirmed ?? false) {
    await ref.read(sessionProvider.notifier).signOut();
  }
}
