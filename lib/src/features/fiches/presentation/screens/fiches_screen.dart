import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/design_system.dart';
import '../../../../routing/app_routes.dart';
import '../../domain/entities/fiche.dart';
import '../providers/fiches_providers.dart';
import '../widgets/fiche_card.dart';
import '../widgets/new_fiche_sheet.dart';

class FichesScreen extends ConsumerWidget {
  const FichesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(fichesQueryProvider);
    final fiches = ref.watch(filteredFichesProvider);
    final all = ref.watch(fichesProvider).value ?? const <Fiche>[];
    final pad = context.isCompact ? DeSpace.pagePhone : DeSpace.pageWide;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateMenu(context),
        icon: const Icon(Icons.add_rounded),
        label: Text('fiche.new_short'.tr()),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(pad, DeSpace.md, pad, 0),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Column(
                  children: [
                    DeSearchField(
                      hint: 'fiches.search_hint'.tr(),
                      initial: query.search,
                      onChanged: (v) =>
                          ref.read(fichesQueryProvider.notifier).search = v,
                    ),
                    const SizedBox(height: DeSpace.md),
                    DeFilterChips<FicheFilter>(
                      values: FicheFilter.values,
                      selected: query.filter,
                      labelOf: (f) => '${'fiches.filter_${f.name}'.tr()} · '
                          '${all.where((x) => matchesFilter(x, f)).length}',
                      onSelected: (f) =>
                          ref.read(fichesQueryProvider.notifier).filter = f,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: DeAsyncBody<List<Fiche>>(
              value: fiches,
              onRetry: () => ref.invalidate(fichesProvider),
              data: (items) {
                if (items.isEmpty) {
                  final filtered = query.search.isNotEmpty ||
                      query.filter != FicheFilter.all;
                  return DeEmptyState(
                    icon: filtered
                        ? Icons.filter_alt_off_outlined
                        : Icons.assignment_outlined,
                    title: filtered
                        ? 'common.no_results'.tr()
                        : 'fiches.empty_title'.tr(),
                    message: filtered
                        ? 'fiches.no_results_message'.tr()
                        : 'fiches.empty_message'.tr(),
                    action: filtered
                        ? null
                        : FilledButton.icon(
                            onPressed: () => showNewFicheSheet(context),
                            icon: const Icon(Icons.add_rounded),
                            label: Text('fiche.new'.tr()),
                          ),
                  );
                }
                return ListView.separated(
                  padding: EdgeInsets.fromLTRB(pad, DeSpace.md, pad, 96),
                  itemCount: items.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: DeSpace.sm),
                  itemBuilder: (context, i) => Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 900),
                      child: FicheCard(
                        fiche: items[i],
                        onTap: () =>
                            context.go(AppRoutes.fiche(items[i].localId)),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showCreateMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(
          DeSpace.lg,
          0,
          DeSpace.lg,
          DeSpace.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const DeIconTile(icon: Icons.note_add_outlined),
              title: Text('fiche.new'.tr()),
              subtitle: Text('fiche.new_desc'.tr()),
              onTap: () {
                Navigator.pop(sheetContext);
                showNewFicheSheet(context);
              },
            ),
            const SizedBox(height: DeSpace.sm),
            ListTile(
              leading: const DeIconTile(
                icon: Icons.bolt_rounded,
                tone: DeToneKind.danger,
              ),
              title: Text('fiche.new_emergency'.tr()),
              subtitle: Text('fiche.new_emergency_desc'.tr()),
              onTap: () {
                Navigator.pop(sheetContext);
                context.push(AppRoutes.emergencyFiche);
              },
            ),
          ],
        ),
      ),
    );
  }
}
