import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/design_system.dart';
import '../../../../routing/app_routes.dart';
import '../../../fiches/domain/entities/fiche.dart';
import '../../../fiches/presentation/providers/fiche_editor_controller.dart';
import '../../../fiches/presentation/providers/fiches_providers.dart';
import '../../../fiches/presentation/widgets/fiche_card.dart';
import '../../../fiches/presentation/widgets/new_fiche_sheet.dart';
import '../../domain/entities/affaire.dart';
import '../providers/affaires_providers.dart';

class AffaireDetailScreen extends StatelessWidget {
  const AffaireDetailScreen({super.key, required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(code)),
      body: AffaireDetailBody(code: code),
    );
  }
}

/// Detail content, also embedded in the list/detail split on tablets.
class AffaireDetailBody extends ConsumerWidget {
  const AffaireDetailBody({super.key, required this.code});

  final String code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final affaire = ref.watch(affaireProvider(code));
    final fiches = ref.watch(fichesForAffaireProvider(code));
    final creating = ref.watch(ficheCreationProvider);
    final text = Theme.of(context).textTheme;

    return DeAsyncBody<Affaire?>(
      value: affaire,
      onRetry: () => ref.invalidate(affaireProvider(code)),
      data: (a) {
        if (a == null) {
          return DeEmptyState(
            icon: Icons.folder_off_outlined,
            title: 'affaires.not_found'.tr(),
            message: code,
          );
        }
        final list = fiches.value ?? const <Fiche>[];
        return DePageBody(
          children: [
            Text(a.title, style: text.headlineSmall),
            const SizedBox(height: DeSpace.xs),
            Text(a.code, style: deMono(context, size: 13)),
            const SizedBox(height: DeSpace.xl),
            DeCard(
              child: Column(
                children: [
                  DeKeyValue(
                      label: 'affaires.code'.tr(), value: a.code, mono: true),
                  DeKeyValue(label: 'affaires.agency'.tr(), value: a.agency),
                  DeKeyValue(label: 'affaires.region'.tr(), value: a.region),
                  DeKeyValue(label: 'affaires.year'.tr(), value: '${a.year}'),
                  DeKeyValue(
                    label: 'affaires.type'.tr(),
                    value: a.isMultiSite
                        ? 'affaires.multi_site'.tr()
                        : 'affaires.single_site'.tr(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DeSpace.xxl),
            DeOverline(
              'affaires.sites'.tr(),
              trailing: Text('${a.sites.length}', style: text.labelMedium),
            ),
            for (final site in a.sites)
              Padding(
                padding: const EdgeInsets.only(bottom: DeSpace.sm),
                child: DeCard(
                  padding: const EdgeInsets.all(DeSpace.md + 2),
                  child: Row(
                    children: [
                      const DeIconTile(
                        icon: Icons.place_outlined,
                        tone: DeToneKind.neutral,
                        size: 40,
                      ),
                      const SizedBox(width: DeSpace.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(site.address, style: text.titleSmall),
                            Text(
                              '${'fiche.site'.tr()} ${site.code}'
                              '${site.latitude != null ? ' · ${site.latitude!.toStringAsFixed(4)}, ${site.longitude!.toStringAsFixed(4)}' : ''}',
                              style: deMono(context),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: DeSpace.sm),
                      FilledButton.tonalIcon(
                        onPressed: creating
                            ? null
                            : () => createFicheForSite(context, ref, a, site),
                        icon: const Icon(Icons.add_rounded),
                        label: Text('fiche.new_short'.tr()),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: DeSpace.xl),
            DeOverline(
              'affaires.related_fiches'.tr(),
              trailing: Text('${list.length}', style: text.labelMedium),
            ),
            if (list.isEmpty)
              DeInfoBanner(message: 'affaires.no_fiches'.tr())
            else
              for (final fiche in list)
                Padding(
                  padding: const EdgeInsets.only(bottom: DeSpace.sm),
                  child: FicheCard(
                    fiche: fiche,
                    onTap: () => context.go(AppRoutes.fiche(fiche.localId)),
                  ),
                ),
          ],
        );
      },
    );
  }
}
