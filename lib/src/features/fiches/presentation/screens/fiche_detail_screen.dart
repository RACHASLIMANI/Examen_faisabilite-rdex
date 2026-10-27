import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/forms/form_rules.dart';
import '../../../../design_system/design_system.dart';
import '../../../../routing/app_routes.dart';
import '../../domain/entities/fiche.dart';
import '../providers/fiches_providers.dart';
import '../widgets/fiche_badges.dart';

class FicheDetailScreen extends ConsumerWidget {
  const FicheDetailScreen({super.key, required this.localId});

  final String localId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fiche = ref.watch(ficheProvider(localId));
    return Scaffold(
      appBar: AppBar(title: Text(fiche.value?.reference ?? '')),
      body: DeAsyncBody<Fiche?>(
        value: fiche,
        onRetry: () => ref.invalidate(fichesProvider),
        data: (f) => f == null
            ? DeEmptyState(
                icon: Icons.search_off_rounded,
                title: 'fiche.not_found'.tr(),
                message: localId,
              )
            : _FicheDetail(fiche: f),
      ),
      bottomNavigationBar: switch (fiche.value) {
        final Fiche f => DeBottomActionBar(
            caption: f.isEditable ? null : 'fiche.pdf_pending'.tr(),
            children: [
              if (f.isEditable)
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () =>
                        context.push(AppRoutes.ficheEdit(f.localId)),
                    icon: const Icon(Icons.edit_outlined),
                    label: Text('fiche.continue'.tr()),
                  ),
                )
              else
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: null,
                    icon: const Icon(Icons.picture_as_pdf_outlined),
                    label: Text('fiche.pdf_preview'.tr()),
                  ),
                ),
            ],
          ),
        _ => null,
      },
    );
  }
}

class _FicheDetail extends ConsumerWidget {
  const _FicheDetail({required this.fiche});

  final Fiche fiche;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final schema = ref.watch(activeSchemaProvider);
    final photos = (fiche.values['photos'] as List<Object?>?)?.length ?? 0;
    final signed = fiche.values['signature'] != null;
    final dateFormat =
        DateFormat.yMMMd(context.locale.toLanguageTag()).add_Hm();

    return DePageBody(
      children: [
        Wrap(
          spacing: DeSpace.sm,
          runSpacing: DeSpace.sm,
          children: [
            FicheStatusPill(fiche.status),
            FicheSyncPill(fiche.syncState),
            if (fiche.isEmergency) const EmergencyPill(),
          ],
        ),
        const SizedBox(height: DeSpace.md),
        Text(
          fiche.isEmergency
              ? fiche.emergency!.locationDescription
              : fiche.context!.affaireTitle,
          style: text.headlineSmall,
        ),
        const SizedBox(height: DeSpace.xs),
        Text(fiche.reference, style: deMono(context, size: 13)),
        if (fiche.syncState == FicheSyncState.failed &&
            fiche.syncError != null) ...[
          const SizedBox(height: DeSpace.lg),
          DeInfoBanner(
            tone: DeToneKind.danger,
            icon: Icons.error_outline_rounded,
            title: 'sync.state_failed'.tr(),
            message: fiche.syncError!.tr(),
          ),
        ],
        const SizedBox(height: DeSpace.xl),
        DeOverline('fiche.context'.tr()),
        DeCard(
          child: Column(
            children: [
              if (fiche.isEmergency) ...[
                DeKeyValue(
                  label: 'emergency.location'.tr(),
                  value: fiche.emergency!.locationDescription,
                ),
                DeKeyValue(
                  label: 'emergency.reason'.tr(),
                  value: fiche.emergency!.reason,
                ),
                DeKeyValue(
                  label: 'fiche.affaire'.tr(),
                  value: 'fiche.emergency_unlinked'.tr(),
                ),
              ] else ...[
                DeKeyValue(
                  label: 'fiche.affaire'.tr(),
                  value: fiche.context!.affaireCode,
                  mono: true,
                ),
                DeKeyValue(
                  label: 'fiche.site'.tr(),
                  value:
                      '${fiche.context!.siteCode} · ${fiche.context!.siteAddress}',
                ),
              ],
              DeKeyValue(label: 'fiche.author'.tr(), value: fiche.authorName),
              DeKeyValue(
                label: 'fiche.created'.tr(),
                value: dateFormat.format(fiche.createdAt),
              ),
              DeKeyValue(
                label: 'fiche.updated'.tr(),
                value: dateFormat.format(fiche.updatedAt),
              ),
              DeKeyValue(
                label: 'fiche.local_id'.tr(),
                value: fiche.localId,
                mono: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: DeSpace.xl),
        DeOverline(
          'fiche.progress'.tr(),
          trailing: schema.isOfficial ? null : DeDemoTag('test_form.tag'.tr()),
        ),
        DeCard(
          padding: const EdgeInsets.symmetric(vertical: DeSpace.xs),
          child: Column(
            children: [
              for (final (i, section) in schema.sections.indexed)
                ListTile(
                  leading: _SectionDot(
                    index: i,
                    done: FormRules.isSectionComplete(section, fiche.values),
                  ),
                  title: Text(section.titleKey.tr(), style: text.bodyMedium),
                  subtitle: Text(
                    switch (FormRules.missingRequired(
                      section,
                      fiche.values,
                    ).length) {
                      0 => 'form.section_complete'.tr(),
                      final n => 'form.missing_n'.tr(namedArgs: {'n': '$n'}),
                    },
                    style: text.labelSmall,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: DeSpace.xl),
        DeOverline('fiche.attachments'.tr()),
        DeResponsiveGrid(
          minItemWidth: 200,
          children: [
            DeCard(
              child: Row(
                children: [
                  const DeIconTile(icon: Icons.photo_library_outlined),
                  const SizedBox(width: DeSpace.md),
                  Expanded(
                    child: Text(
                      'fiche.photos_n'.tr(namedArgs: {'n': '$photos'}),
                      style: text.titleSmall,
                    ),
                  ),
                ],
              ),
            ),
            DeCard(
              child: Row(
                children: [
                  DeIconTile(
                    icon: Icons.draw_outlined,
                    tone: signed ? DeToneKind.success : DeToneKind.neutral,
                  ),
                  const SizedBox(width: DeSpace.md),
                  Expanded(
                    child: Text(
                      signed ? 'fiche.signed'.tr() : 'fiche.not_signed'.tr(),
                      style: text.titleSmall?.copyWith(
                        color: signed ? null : scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SectionDot extends StatelessWidget {
  const _SectionDot({required this.index, required this.done});

  final int index;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 28,
      height: 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: done ? scheme.secondary : context.status.surfaceMuted,
      ),
      child: done
          ? Icon(Icons.check_rounded, size: 16, color: scheme.onSecondary)
          : Text('${index + 1}', style: Theme.of(context).textTheme.labelSmall),
    );
  }
}
