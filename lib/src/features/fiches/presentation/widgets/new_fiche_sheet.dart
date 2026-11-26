import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../design_system/design_system.dart';
import '../../../../routing/app_routes.dart';
import '../../../affaires/domain/entities/affaire.dart';
import '../../../affaires/presentation/providers/affaires_providers.dart';
import '../../../auth/presentation/providers/session_controller.dart';
import '../../../visites/presentation/start_visite_for_site.dart';
import '../../domain/entities/fiche.dart';
import '../providers/fiche_editor_controller.dart';

/// Picks an affair + site, creates the draft and opens the editor.
Future<void> showNewFicheSheet(BuildContext context, {Affaire? affaire}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    constraints: const BoxConstraints(maxWidth: DeSpace.readableWidth),
    builder: (_) => FractionallySizedBox(
      heightFactor: 0.85,
      child: _NewFicheSheet(preselected: affaire),
    ),
  );
}

/// Creates a draft for [site] and opens it in the editor.
Future<void> createFicheForSite(
  BuildContext context,
  WidgetRef ref,
  Affaire affaire,
  Site site,
) async {
  if (!ref.read(appEnvironmentProvider).demoMode) {
    return startVisiteForAffaireSite(
      context,
      ref,
      affaire: affaire,
      site: site,
    );
  }
  final engineer = ref.read(sessionProvider).value;
  final localId = await ref.read(ficheCreationProvider.notifier).create(
        authorName: engineer?.fullName ?? '',
        context: FicheContext(
          affaireCode: affaire.code,
          affaireTitle: affaire.title,
          siteCode: site.code,
          siteAddress: site.address,
        ),
      );
  if (context.mounted) context.push(AppRoutes.ficheEdit(localId));
}

class _NewFicheSheet extends ConsumerStatefulWidget {
  const _NewFicheSheet({this.preselected});

  final Affaire? preselected;

  @override
  ConsumerState<_NewFicheSheet> createState() => _NewFicheSheetState();
}

class _NewFicheSheetState extends ConsumerState<_NewFicheSheet> {
  String _query = '';
  late String? _expanded = widget.preselected?.code;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final creating = ref.watch(ficheCreationProvider);
    final affaires = ref.watch(affairesProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DeSpace.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('fiche.new'.tr(), style: text.titleLarge),
          const SizedBox(height: DeSpace.xs),
          Text('fiche.new_pick_site'.tr(), style: text.bodySmall),
          const SizedBox(height: DeSpace.md),
          DeSearchField(
            hint: 'affaires.search_hint'.tr(),
            onChanged: (v) => setState(() => _query = v.toLowerCase()),
          ),
          if (creating) const LinearProgressIndicator(),
          const SizedBox(height: DeSpace.sm),
          Expanded(
            child: DeAsyncBody<List<Affaire>>(
              value: affaires,
              data: (list) {
                final visible = [
                  for (final a in list)
                    if (_query.isEmpty ||
                        a.code.toLowerCase().contains(_query) ||
                        a.title.toLowerCase().contains(_query))
                      a,
                ];
                if (visible.isEmpty) {
                  return DeEmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'common.no_results'.tr(),
                    message: 'affaires.no_results_message'.tr(),
                  );
                }
                return ListView(
                  children: [
                    for (final a in visible) _affaireTile(context, a, creating),
                    const SizedBox(height: DeSpace.lg),
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        context.push(AppRoutes.emergencyFiche);
                      },
                      icon: const Icon(Icons.bolt_rounded),
                      label: Text('fiche.new_emergency_hint'.tr()),
                    ),
                    const SizedBox(height: DeSpace.xxl),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _affaireTile(BuildContext context, Affaire a, bool creating) {
    final expanded = _expanded == a.code;
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(a.title, style: Theme.of(context).textTheme.titleSmall),
          subtitle: Text(a.code, style: deMono(context)),
          trailing: Icon(
            expanded ? Icons.expand_less_rounded : Icons.expand_more_rounded,
          ),
          onTap: () => setState(() => _expanded = expanded ? null : a.code),
        ),
        if (expanded)
          for (final site in a.sites)
            ListTile(
              contentPadding: const EdgeInsetsDirectional.only(
                start: DeSpace.lg,
              ),
              leading: const Icon(Icons.place_outlined),
              title: Text(site.address),
              subtitle: Text(
                '${'fiche.site'.tr()} ${site.code}',
                style: deMono(context),
              ),
              trailing: const Icon(Icons.add_circle_outline_rounded),
              enabled: !creating,
              onTap: () async {
                final navigator = Navigator.of(context);
                navigator.pop();
                await createFicheForSite(context, ref, a, site);
              },
            ),
        Divider(color: context.status.line),
      ],
    );
  }
}
