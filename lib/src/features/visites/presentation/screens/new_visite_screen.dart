import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/design_system.dart';
import '../../../../routing/app_routes.dart';
import '../../../affaires/domain/entities/affaire.dart';
import '../../../affaires/presentation/providers/affaires_providers.dart';
import '../../../auth/presentation/providers/session_controller.dart';
import '../../domain/entities/visite.dart';
import '../../domain/repositories/visites_repository.dart';
import '../../domain/rules/creation_decision.dart';
import '../providers/visites_providers.dart';
import '../widgets/visite_badges.dart';

/// New preliminary visit: affair → site → backend creation rule.
///
/// The three cases of `VisitePreliminaireController::store`: first visit,
/// new version after an unfavourable central opinion, or refused because a
/// report already exists. A visit always belongs to an affair and a site.
class NewVisiteScreen extends ConsumerStatefulWidget {
  const NewVisiteScreen({super.key});

  @override
  ConsumerState<NewVisiteScreen> createState() => _NewVisiteScreenState();
}

class _NewVisiteScreenState extends ConsumerState<NewVisiteScreen> {
  String _search = '';
  Affaire? _affaire;
  Site? _site;
  CreationKind? _kind;
  bool _offline = false;

  Future<void> _selectSite(Affaire affaire, Site site) async {
    setState(() {
      _affaire = affaire;
      _site = site;
      _kind = null;
      _offline = false;
    });
    final actions = ref.read(visiteActionsProvider.notifier);
    try {
      final existence = await actions.checkExistence(affaire.code, site.code);
      if (!mounted) return;
      setState(() => _kind = CreationDecision.decide(existence));
    } on VisiteException catch (e) {
      if (!mounted) return;
      if (e.messageKey == 'visites.error_network') {
        // Offline: a local draft can be prepared; the server applies the
        // rule again when it is sent.
        setState(() {
          _kind = CreationKind.premiereVisite;
          _offline = true;
        });
      } else {
        // Back to the affair list (no endless progress bar); retry by
        // selecting the site again.
        setState(() {
          _affaire = null;
          _site = null;
        });
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(visiteErrorText(e))));
      }
    }
  }

  /// "Création fiche (Cas d'urgence)": temporary reference URG-AAAA-NNN,
  /// linked to the real affair later (required before sending).
  Future<void> _createEmergency() async {
    final engineer = ref.read(sessionProvider).value;
    try {
      final draft = await ref
          .read(visiteActionsProvider.notifier)
          .createEmergency(structureName: engineer?.structure);
      if (mounted) context.pushReplacement(AppRoutes.visiteEdit(draft.localId));
    } on Object catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(visiteErrorText(e))));
    }
  }

  Future<void> _create() async {
    final affaire = _affaire;
    final site = _site;
    final kind = _kind;
    if (affaire == null || site == null || kind == null) return;

    // An unsent local draft for the same affair/site is reopened instead of
    // creating a second one.
    final drafts = ref.read(localVisitesProvider).value ?? const [];
    for (final d in drafts) {
      if (d.context.affaireCode == affaire.code &&
          d.context.siteCode == site.code &&
          d.serverId == null) {
        context.pushReplacement(AppRoutes.visiteEdit(d.localId));
        return;
      }
    }

    final engineer = ref.read(sessionProvider).value;
    try {
      final draft = await ref.read(visiteActionsProvider.notifier).create(
            numeroVisite: kind == CreationKind.nouvelleVersion ? 2 : 1,
            context: VisiteContext(
              affaireCode: affaire.code,
              siteCode: site.code,
              affaireTitle: affaire.title.isEmpty ? null : affaire.title,
              operationTitle: affaire.operationTitle,
              clientName: affaire.clientName,
              structureName: engineer?.structure,
              siteAddress: site.address.isEmpty ? null : site.address,
            ),
          );
      if (mounted) context.pushReplacement(AppRoutes.visiteEdit(draft.localId));
    } on Object catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(visiteErrorText(e))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final affaires = ref.watch(affairesProvider);
    final busy = ref.watch(visiteActionsProvider);
    final q = _search.trim().toLowerCase();

    return Scaffold(
      appBar: AppBar(title: Text('visites.new_title'.tr())),
      // The emergency card never depends on the affairs list: it stays
      // available while the list loads or fails.
      body: Builder(
        builder: (context) {
          final list = affaires.value ?? const <Affaire>[];
          final filtered = [
            for (final a in list)
              if (q.isEmpty ||
                  a.code.toLowerCase().contains(q) ||
                  a.title.toLowerCase().contains(q) ||
                  (a.clientName ?? '').toLowerCase().contains(q))
                a,
          ];
          return DePageBody(
            children: [
              DeInfoBanner(
                icon: Icons.info_outline_rounded,
                message: 'visites.new_help'.tr(),
              ),
              const SizedBox(height: DeSpace.lg),
              if (_affaire != null && _site != null)
                _DecisionCard(
                  affaire: _affaire!,
                  site: _site!,
                  kind: _kind,
                  offline: _offline,
                  busy: busy,
                  onCreate: _create,
                  onCancel: () => setState(() {
                    _affaire = null;
                    _site = null;
                    _kind = null;
                  }),
                )
              else ...[
                // Emergency creation: no existing affair needed.
                DeCard(
                  onTap: busy ? null : _createEmergency,
                  child: Row(
                    children: [
                      const DeIconTile(
                        icon: Icons.bolt_rounded,
                        tone: DeToneKind.danger,
                      ),
                      const SizedBox(width: DeSpace.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'visites.urgence.create'.tr(),
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                            Text(
                              'visites.urgence.create_desc'.tr(),
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
                const SizedBox(height: DeSpace.lg),
                DeOverline('visites.new_pick_affaire'.tr()),
                DeSearchField(
                  hint: 'visites.new_search'.tr(),
                  initial: _search,
                  onChanged: (v) => setState(() => _search = v),
                ),
                const SizedBox(height: DeSpace.md),
                if (affaires.hasError && list.isEmpty)
                  DeErrorView(
                    error: affaires.error!,
                    onRetry: () => ref.invalidate(affairesProvider),
                  )
                else if (affaires.isLoading && list.isEmpty)
                  const SizedBox(height: 200, child: DeSkeletonList(count: 2))
                else if (filtered.isEmpty)
                  DeEmptyState(
                    icon: Icons.work_outline_rounded,
                    title: 'common.no_results'.tr(),
                    message: 'visites.new_no_affaire'.tr(),
                  ),
                for (final a in filtered)
                  Padding(
                    padding: const EdgeInsets.only(bottom: DeSpace.sm),
                    child: DeCard(
                      padding: const EdgeInsets.all(DeSpace.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(a.title,
                              style: Theme.of(context).textTheme.titleSmall),
                          Text(
                            [a.code, if (a.clientName != null) a.clientName!]
                                .join(' · '),
                            style: deMono(context),
                          ),
                          const SizedBox(height: DeSpace.sm),
                          if (a.sites.isEmpty)
                            Text(
                              'visites.new_no_site'.tr(),
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          Wrap(
                            spacing: DeSpace.sm,
                            runSpacing: DeSpace.sm,
                            children: [
                              for (final s in a.sites)
                                ActionChip(
                                  avatar: const Icon(Icons.place_outlined,
                                      size: 18),
                                  label: Text(
                                    s.address.isEmpty
                                        ? '${'visites.form.site'.tr()} ${s.code}'
                                        : '${s.code} · ${s.address}',
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  onPressed:
                                      busy ? null : () => _selectSite(a, s),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _DecisionCard extends StatelessWidget {
  const _DecisionCard({
    required this.affaire,
    required this.site,
    required this.kind,
    required this.offline,
    required this.busy,
    required this.onCreate,
    required this.onCancel,
  });

  final Affaire affaire;
  final Site site;
  final CreationKind? kind;
  final bool offline;
  final bool busy;
  final VoidCallback onCreate;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final k = kind;
    return DeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DeOverline('visites.new_selection'.tr()),
          DeKeyValue(
              label: 'visites.form.affaire'.tr(),
              value: affaire.code,
              mono: true),
          DeKeyValue(
              label: 'visites.form.site'.tr(), value: site.code, mono: true),
          if (affaire.title.isNotEmpty)
            DeKeyValue(
                label: 'visites.form.affaire_title'.tr(), value: affaire.title),
          const SizedBox(height: DeSpace.md),
          if (k == null)
            const LinearProgressIndicator()
          else
            DeInfoBanner(
              tone: switch (k) {
                CreationKind.premiereVisite =>
                  offline ? DeToneKind.warning : DeToneKind.success,
                CreationKind.nouvelleVersion => DeToneKind.info,
                CreationKind.bloquee => DeToneKind.danger,
              },
              icon: switch (k) {
                CreationKind.bloquee => Icons.block_rounded,
                _ => Icons.check_circle_outline_rounded,
              },
              message: offline
                  ? 'visites.kind.offline'.tr()
                  : 'visites.kind.${k.name}'.tr(),
            ),
          const SizedBox(height: DeSpace.lg),
          Row(
            children: [
              OutlinedButton(
                  onPressed: onCancel, child: Text('common.cancel'.tr())),
              const SizedBox(width: DeSpace.md),
              Expanded(
                child: FilledButton.icon(
                  onPressed: k == null || k == CreationKind.bloquee || busy
                      ? null
                      : onCreate,
                  icon: const Icon(Icons.edit_note_rounded),
                  label: Text(
                    k == CreationKind.nouvelleVersion
                        ? 'visites.create_version'.tr()
                        : 'visites.create'.tr(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
