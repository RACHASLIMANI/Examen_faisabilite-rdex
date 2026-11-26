import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/design_system.dart';
import '../../../../routing/app_routes.dart';
import '../../../visites/presentation/start_visite_for_site.dart';
import '../../domain/entities/affaire.dart';
import '../providers/affaires_providers.dart';
import 'affaire_detail_screen.dart';

class AffairesScreen extends ConsumerStatefulWidget {
  const AffairesScreen({super.key});

  @override
  ConsumerState<AffairesScreen> createState() => _AffairesScreenState();
}

class _AffairesScreenState extends ConsumerState<AffairesScreen> {
  /// Selection used by the list/detail split on expanded screens.
  String? _selected;

  /// Guards against a second tap while a visit form is being opened.
  bool _opening = false;

  /// A single-site affair opens the visit form of that site directly
  /// (creates the draft, or reopens the unsent one); with several sites the
  /// affair detail lets the engineer pick the site (user decision
  /// 2026-11-12).
  Future<void> _open(Affaire a, {required bool split}) async {
    if (a.sites.length != 1) {
      split
          ? setState(() => _selected = a.code)
          : context.go(AppRoutes.affaire(a.code));
      return;
    }
    if (_opening) return;
    _opening = true;
    try {
      await startVisiteForAffaireSite(
        context,
        ref,
        affaire: a,
        site: a.sites.single,
      );
    } finally {
      _opening = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(affairesQueryProvider);
    final affaires = ref.watch(filteredAffairesProvider);
    final counts = ref.watch(ficheCountByAffaireProvider);
    final split = context.isExpanded;
    final pad = context.isCompact ? DeSpace.pagePhone : DeSpace.pageWide;

    final list = Column(
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(pad, DeSpace.md, pad, 0),
          child: Column(
            children: [
              DeSearchField(
                hint: 'affaires.search_hint'.tr(),
                initial: query.search,
                onChanged: (v) =>
                    ref.read(affairesQueryProvider.notifier).search = v,
              ),
              const SizedBox(height: DeSpace.md),
              DeFilterChips<AffaireFilter>(
                values: AffaireFilter.values,
                selected: query.filter,
                labelOf: (f) => 'affaires.filter_${f.name}'.tr(),
                onSelected: (f) =>
                    ref.read(affairesQueryProvider.notifier).filter = f,
              ),
            ],
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async => ref.invalidate(affairesProvider),
            child: DeAsyncBody<List<Affaire>>(
              value: affaires,
              onRetry: () => ref.invalidate(affairesProvider),
              data: (items) {
                if (items.isEmpty) {
                  return DeEmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'common.no_results'.tr(),
                    message: 'affaires.no_results_message'.tr(),
                  );
                }
                return ListView.separated(
                  padding:
                      EdgeInsets.fromLTRB(pad, DeSpace.md, pad, DeSpace.xxl),
                  itemCount: items.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: DeSpace.sm),
                  itemBuilder: (context, i) {
                    final a = items[i];
                    return AffaireCard(
                      affaire: a,
                      ficheCount: counts[a.code] ?? 0,
                      selected: split && _selected == a.code,
                      onTap: () => _open(a, split: split),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );

    if (!split) return list;
    return Row(
      children: [
        SizedBox(width: 420, child: list),
        VerticalDivider(width: 1, color: context.status.line),
        Expanded(
          child: _selected == null
              ? DeEmptyState(
                  icon: Icons.folder_open_outlined,
                  title: 'affaires.select_title'.tr(),
                  message: 'affaires.select_message'.tr(),
                )
              : AffaireDetailBody(code: _selected!, key: ValueKey(_selected)),
        ),
      ],
    );
  }
}

class AffaireCard extends StatelessWidget {
  const AffaireCard({
    super.key,
    required this.affaire,
    required this.ficheCount,
    required this.onTap,
    this.selected = false,
  });

  final Affaire affaire;
  final int ficheCount;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return DeCard(
      onTap: onTap,
      color: selected ? scheme.primaryContainer : null,
      padding: const EdgeInsets.all(DeSpace.md + 2),
      child: Row(
        children: [
          const DeIconTile(
              icon: Icons.domain_rounded, tone: DeToneKind.neutral),
          const SizedBox(width: DeSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(affaire.title, style: text.titleSmall),
                const SizedBox(height: DeSpace.xxs),
                Text(
                  '${affaire.code} · ${affaire.agency}',
                  style: deMono(context),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: DeSpace.sm),
                Wrap(
                  spacing: DeSpace.xs + 2,
                  runSpacing: DeSpace.xs + 2,
                  children: [
                    DeStatusPill(
                      label: 'affaires.sites_count'.tr(
                        namedArgs: {'n': '${affaire.sites.length}'},
                      ),
                      icon: Icons.place_outlined,
                    ),
                    DeStatusPill(
                      label: 'affaires.fiches_count'.tr(
                        namedArgs: {'n': '$ficheCount'},
                      ),
                      tone:
                          ficheCount > 0 ? DeToneKind.info : DeToneKind.neutral,
                      icon: Icons.assignment_outlined,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
        ],
      ),
    );
  }
}
