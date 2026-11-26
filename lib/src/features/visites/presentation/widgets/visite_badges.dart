import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../design_system/design_system.dart';
import '../../domain/entities/visite.dart';

class VisiteStatusPill extends StatelessWidget {
  const VisiteStatusPill(this.status, {super.key});

  final VisiteStatus status;

  @override
  Widget build(BuildContext context) => DeStatusPill(
        label: 'visites.status.${status.name}'.tr(),
        tone: switch (status) {
          VisiteStatus.brouillon => DeToneKind.neutral,
          VisiteStatus.aValider => DeToneKind.info,
          VisiteStatus.approuvee => DeToneKind.success,
          VisiteStatus.rejetee => DeToneKind.danger,
        },
        icon: switch (status) {
          VisiteStatus.brouillon => Icons.edit_note_rounded,
          VisiteStatus.aValider => Icons.hourglass_top_rounded,
          VisiteStatus.approuvee => Icons.verified_outlined,
          VisiteStatus.rejetee => Icons.block_rounded,
        },
      );
}

class VisiteSyncPill extends StatelessWidget {
  const VisiteSyncPill(this.state, {super.key});

  final VisiteSyncState state;

  @override
  Widget build(BuildContext context) => DeStatusPill(
        label: 'visites.sync.${state.name}'.tr(),
        tone: switch (state) {
          VisiteSyncState.synced => DeToneKind.success,
          VisiteSyncState.failed => DeToneKind.danger,
          VisiteSyncState.uploading => DeToneKind.info,
          VisiteSyncState.localOnly ||
          VisiteSyncState.pending =>
            DeToneKind.warning,
        },
        icon: switch (state) {
          VisiteSyncState.synced => Icons.cloud_done_outlined,
          VisiteSyncState.failed => Icons.cloud_off_outlined,
          VisiteSyncState.uploading => Icons.cloud_upload_outlined,
          VisiteSyncState.localOnly ||
          VisiteSyncState.pending =>
            Icons.cloud_queue_outlined,
        },
      );
}

/// Row of the fiches list (local report or server visit).
class VisiteCard extends StatelessWidget {
  const VisiteCard({
    super.key,
    required this.affaireCode,
    required this.siteCode,
    required this.status,
    required this.onTap,
    this.title,
    this.address,
    this.numeroVisite = 1,
    this.syncState,
    this.numeroLocal,
    this.date,
    this.urgence = false,
    this.note,
    this.onPdf,
  });

  /// A report stored on the device: local number, affair (or emergency)
  /// reference, date, status, sync state and the PDF shortcut.
  factory VisiteCard.local(
    VisiteDraft d, {
    Key? key,
    required VoidCallback onTap,
    required VoidCallback onPdf,
  }) =>
      VisiteCard(
        key: key,
        affaireCode: d.context.affaireCode,
        siteCode: d.context.siteCode,
        status: d.status,
        onTap: onTap,
        title: d.context.affaireTitle,
        address: d.context.siteAddress,
        numeroVisite: d.numeroVisite,
        // "Non envoyée" is implied for a report never sent (drafts): the
        // tag is only shown once there is something to tell (sent, changes
        // to send, sending, failed).
        syncState:
            d.syncState == VisiteSyncState.localOnly ? null : d.syncState,
        numeroLocal: d.numeroLocal,
        date: d.header.dateDebut ?? d.createdAt,
        urgence: d.urgenceRef != null,
        note: d.needsAffaireLink
            ? 'visites.link_required'.tr()
            : d.validationPending
                ? 'visites.validation_queued'.tr()
                : null,
        onPdf: onPdf,
      );

  final String affaireCode;
  final String siteCode;
  final VisiteStatus status;
  final VoidCallback onTap;
  final String? title;

  /// Site address, shown with a location icon.
  final String? address;
  final int numeroVisite;
  final VisiteSyncState? syncState;
  final String? numeroLocal;
  final DateTime? date;
  final bool urgence;
  final String? note;
  final VoidCallback? onPdf;

  static String _date(DateTime d) => '${d.day.toString().padLeft(2, '0')}/'
      '${d.month.toString().padLeft(2, '0')}/${d.year}';

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final reference = [
      affaireCode,
      if (siteCode.isNotEmpty) '${'visites.form.site'.tr()} $siteCode',
      if (numeroVisite > 1) 'V$numeroVisite',
    ].join(' · ');
    return DeCard(
      onTap: onTap,
      padding: const EdgeInsets.all(DeSpace.md + 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DeIconTile(
            icon: urgence ? Icons.bolt_rounded : Icons.fact_check_outlined,
            tone: urgence ? DeToneKind.danger : DeToneKind.info,
          ),
          const SizedBox(width: DeSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (numeroLocal != null || date != null)
                  Text(
                    [numeroLocal, if (date != null) _date(date!)]
                        .whereType<String>()
                        .join(' · '),
                    style: text.labelMedium,
                  ),
                Text(
                  title ?? affaireCode,
                  style: text.titleSmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: DeSpace.xxs),
                Text(
                  reference,
                  style: deMono(context),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (address != null && address!.trim().isNotEmpty) ...[
                  const SizedBox(height: DeSpace.xs),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.place_outlined,
                        size: 16,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: DeSpace.xs),
                      Expanded(
                        child: Text(
                          address!.trim(),
                          style: text.bodySmall,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
                if (note != null) ...[
                  const SizedBox(height: DeSpace.xxs),
                  Text(
                    note!,
                    style: text.labelSmall?.copyWith(
                      color: context.status.warning.foreground,
                    ),
                  ),
                ],
                const SizedBox(height: DeSpace.sm),
                Wrap(
                  spacing: DeSpace.sm,
                  runSpacing: DeSpace.xs,
                  children: [
                    VisiteStatusPill(status),
                    if (syncState != null) VisiteSyncPill(syncState!),
                  ],
                ),
              ],
            ),
          ),
          if (onPdf != null)
            IconButton(
              tooltip: 'visites.pdf'.tr(),
              onPressed: onPdf,
              icon: const Icon(Icons.picture_as_pdf_outlined),
            ),
        ],
      ),
    );
  }
}

/// User-facing text of a visit error (server message when present).
String visiteErrorText(Object error) {
  final message = '$error';
  return message.startsWith('visites.') || message.startsWith('auth.')
      ? message.tr()
      : message;
}
