import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/design_system.dart';
import '../../../../routing/app_routes.dart';
import '../../../auth/presentation/providers/session_controller.dart';
import '../providers/visites_providers.dart';
import '../widgets/visite_badges.dart';

/// "Fiches": the preliminary visit reports created by the signed-in engineer
/// (stored on the device, emergency ones included), filtered on their
/// stored state.
class VisitesScreen extends ConsumerWidget {
  const VisitesScreen({super.key});

  Future<void> _createEmergency(BuildContext context, WidgetRef ref) async {
    final engineer = ref.read(sessionProvider).value;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final draft = await ref
          .read(visiteActionsProvider.notifier)
          .createEmergency(structureName: engineer?.structure);
      if (context.mounted) context.push(AppRoutes.visiteEdit(draft.localId));
    } on Object catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(visiteErrorText(e))));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(visitesQueryProvider);
    final all = ref.watch(localVisitesProvider).value ?? const [];
    final local = ref.watch(filteredLocalVisitesProvider);
    final busy = ref.watch(visiteActionsProvider);
    final pad = context.isCompact ? DeSpace.pagePhone : DeSpace.pageWide;

    Widget constrained(Widget child) => Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: child,
          ),
        );

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      // Regular reports are created from an affair (Affaires tab); this
      // button creates an emergency report directly (user decision
      // 2026-11-12): temporary reference URG-AAAA-NNN, linked to the real
      // affair later.
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'new-visite',
        onPressed: busy ? null : () => _createEmergency(context, ref),
        icon: const Icon(Icons.bolt_rounded),
        label: Text('fiche.new_emergency'.tr()),
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(localVisitesProvider),
        child: ListView(
          padding: EdgeInsets.fromLTRB(pad, DeSpace.md, pad, 120),
          children: [
            constrained(
              Column(
                children: [
                  DeSearchField(
                    hint: 'visites.search_hint'.tr(),
                    initial: query.search,
                    onChanged: (v) =>
                        ref.read(visitesQueryProvider.notifier).search = v,
                  ),
                  const SizedBox(height: DeSpace.md),
                  DeFilterChips<FicheListFilter>(
                    values: FicheListFilter.values,
                    selected: query.filter,
                    labelOf: (f) => '${'visites.filter.${f.name}'.tr()} · '
                        '${all.where(f.matches).length}',
                    onSelected: (f) =>
                        ref.read(visitesQueryProvider.notifier).filter = f,
                  ),
                  if (busy) const LinearProgressIndicator(),
                ],
              ),
            ),
            const SizedBox(height: DeSpace.lg),
            constrained(
              switch (local) {
                AsyncValue(:final value?, hasValue: true) => value.isEmpty
                    ? DeEmptyState(
                        icon: Icons.fact_check_outlined,
                        title: 'visites.empty_title'.tr(),
                        message: 'visites.empty_message'.tr(),
                      )
                    : Column(
                        children: [
                          for (final d in value)
                            Padding(
                              padding:
                                  const EdgeInsets.only(bottom: DeSpace.sm),
                              child: VisiteCard.local(
                                d,
                                onTap: () =>
                                    context.push(AppRoutes.visite(d.localId)),
                                onPdf: () => context
                                    .push(AppRoutes.visitePdf(d.localId)),
                              ),
                            ),
                        ],
                      ),
                AsyncError(:final error) => DeErrorView(error: error),
                // The skeleton is itself a list: bound it inside this one.
                _ => const SizedBox(
                    height: 200,
                    child: DeSkeletonList(count: 2),
                  ),
              },
            ),
          ],
        ),
      ),
    );
  }
}
