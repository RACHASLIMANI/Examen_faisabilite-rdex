import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../design_system/design_system.dart';
import '../../domain/entities/fiche.dart';
import 'fiche_badges.dart';

class FicheCard extends StatelessWidget {
  const FicheCard({
    super.key,
    required this.fiche,
    required this.onTap,
    this.selected = false,
  });

  final Fiche fiche;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final title = fiche.isEmergency
        ? fiche.emergency!.locationDescription
        : fiche.context!.affaireTitle;
    final subtitle = fiche.isEmergency
        ? 'fiche.emergency_unlinked'.tr()
        : '${fiche.context!.affaireCode} · ${'fiche.site'.tr()} ${fiche.context!.siteCode}';

    return DeCard(
      onTap: onTap,
      color: selected ? scheme.primaryContainer : null,
      padding: const EdgeInsets.all(DeSpace.md + 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DeIconTile(
            icon: fiche.isEmergency
                ? Icons.bolt_rounded
                : Icons.assignment_outlined,
            tone: fiche.isEmergency ? DeToneKind.danger : DeToneKind.info,
          ),
          const SizedBox(width: DeSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: text.titleSmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: DeSpace.xxs),
                Text(
                  '${fiche.reference} · $subtitle',
                  style: deMono(context),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: DeSpace.sm),
                Wrap(
                  spacing: DeSpace.xs + 2,
                  runSpacing: DeSpace.xs + 2,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    FicheStatusPill(fiche.status),
                    FicheSyncPill(fiche.syncState),
                    Text(
                      relativeTime(context, fiche.updatedAt),
                      style: text.labelSmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: scheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
