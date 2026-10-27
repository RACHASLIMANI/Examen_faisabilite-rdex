import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../design_system/design_system.dart';
import '../../domain/entities/fiche.dart';

class FicheStatusPill extends StatelessWidget {
  const FicheStatusPill(this.status, {super.key});

  final FicheStatus status;

  @override
  Widget build(BuildContext context) => switch (status) {
        FicheStatus.draft => DeStatusPill(
            label: 'fiche.status_draft'.tr(),
            icon: Icons.edit_note_rounded,
          ),
        FicheStatus.validated => DeStatusPill(
            label: 'fiche.status_validated'.tr(),
            tone: DeToneKind.ink,
            icon: Icons.verified_outlined,
          ),
      };
}

class FicheSyncPill extends StatelessWidget {
  const FicheSyncPill(this.state, {super.key});

  final FicheSyncState state;

  @override
  Widget build(BuildContext context) => switch (state) {
        FicheSyncState.localOnly => DeStatusPill(
            label: 'sync.state_local'.tr(),
            icon: Icons.phone_android_rounded,
          ),
        FicheSyncState.pending => DeStatusPill(
            label: 'sync.state_pending'.tr(),
            tone: DeToneKind.warning,
            icon: Icons.schedule_rounded,
          ),
        FicheSyncState.uploading => DeStatusPill(
            label: 'sync.state_uploading'.tr(),
            tone: DeToneKind.info,
            icon: Icons.cloud_upload_outlined,
          ),
        FicheSyncState.synced => DeStatusPill(
            label: 'sync.state_synced'.tr(),
            tone: DeToneKind.success,
            icon: Icons.cloud_done_outlined,
          ),
        FicheSyncState.failed => DeStatusPill(
            label: 'sync.state_failed'.tr(),
            tone: DeToneKind.danger,
            icon: Icons.error_outline_rounded,
          ),
      };
}

class EmergencyPill extends StatelessWidget {
  const EmergencyPill({super.key});

  @override
  Widget build(BuildContext context) => DeStatusPill(
        label: 'fiche.emergency'.tr(),
        tone: DeToneKind.danger,
        icon: Icons.bolt_rounded,
      );
}

/// Compact relative time ("il y a 5 min").
String relativeTime(BuildContext context, DateTime date) {
  final diff = DateTime.now().difference(date);
  if (diff.inMinutes < 1) return 'time.just_now'.tr();
  if (diff.inMinutes < 60) {
    return 'time.minutes_ago'.tr(namedArgs: {'n': '${diff.inMinutes}'});
  }
  if (diff.inHours < 24) {
    return 'time.hours_ago'.tr(namedArgs: {'n': '${diff.inHours}'});
  }
  if (diff.inDays < 7) {
    return 'time.days_ago'.tr(namedArgs: {'n': '${diff.inDays}'});
  }
  return DateFormat.yMMMd(context.locale.toLanguageTag()).format(date);
}
