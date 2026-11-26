import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../design_system/design_system.dart';
import '../../../affaires/domain/entities/affaire.dart';
import '../../../affaires/presentation/providers/affaires_providers.dart';
import '../../domain/entities/visite.dart';
import '../providers/visites_providers.dart';
import 'visite_badges.dart';

/// Emergency report notice: temporary reference, and — until linked — the
/// action that links it to the real affair/site so it can be sent.
class VisiteUrgenceBanner extends ConsumerWidget {
  const VisiteUrgenceBanner({super.key, required this.draft});

  final VisiteDraft draft;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final linked = !draft.needsAffaireLink;
    return DeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              DeIconTile(
                icon: Icons.bolt_rounded,
                tone: linked ? DeToneKind.info : DeToneKind.danger,
              ),
              const SizedBox(width: DeSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'visites.urgence.title'.tr(),
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    Text(draft.urgenceRef!, style: deMono(context)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: DeSpace.md),
          Text(
            linked
                ? 'visites.urgence.linked'.tr(
                    namedArgs: {'code': draft.context.affaireCode},
                  )
                : 'visites.urgence.not_linked'.tr(),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          if (!linked && draft.isEditable) ...[
            const SizedBox(height: DeSpace.md),
            OutlinedButton.icon(
              onPressed: () => showLinkAffaireSheet(context, draft),
              icon: const Icon(Icons.link_rounded),
              label: Text('visites.urgence.link'.tr()),
            ),
          ],
        ],
      ),
    );
  }
}

/// Picks the real affair/site of an emergency report.
Future<void> showLinkAffaireSheet(BuildContext context, VisiteDraft draft) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _LinkAffaireSheet(draft: draft),
    );

class _LinkAffaireSheet extends ConsumerStatefulWidget {
  const _LinkAffaireSheet({required this.draft});

  final VisiteDraft draft;

  @override
  ConsumerState<_LinkAffaireSheet> createState() => _LinkAffaireSheetState();
}

class _LinkAffaireSheetState extends ConsumerState<_LinkAffaireSheet> {
  String _search = '';

  Future<void> _link(Affaire a, Site s) async {
    final c = widget.draft.context;
    try {
      await ref.read(visiteActionsProvider.notifier).linkAffaire(
            widget.draft.localId,
            VisiteContext(
              affaireCode: a.code,
              siteCode: s.code,
              affaireTitle: a.title.isEmpty ? c.affaireTitle : a.title,
              operationTitle: a.operationTitle ?? c.operationTitle,
              clientName: a.clientName ?? c.clientName,
              structureName: c.structureName,
              chargeAffaire: c.chargeAffaire,
              siteAddress: s.address.isEmpty ? null : s.address,
            ),
          );
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('visites.urgence.linked_done'.tr())),
      );
    } on Object catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(visiteErrorText(e))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final affaires = ref.watch(affairesProvider);
    final q = _search.trim().toLowerCase();
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      builder: (context, scroll) => DeAsyncBody<List<Affaire>>(
        value: affaires,
        onRetry: () => ref.invalidate(affairesProvider),
        data: (list) => ListView(
          controller: scroll,
          padding: const EdgeInsets.all(DeSpace.lg),
          children: [
            Text(
              'visites.urgence.link'.tr(),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: DeSpace.md),
            DeSearchField(
              hint: 'visites.new_search'.tr(),
              initial: _search,
              onChanged: (v) => setState(() => _search = v),
            ),
            const SizedBox(height: DeSpace.md),
            for (final a in list)
              if (q.isEmpty ||
                  a.code.toLowerCase().contains(q) ||
                  a.title.toLowerCase().contains(q))
                for (final s in a.sites)
                  ListTile(
                    title: Text(a.title.isEmpty ? a.code : a.title),
                    subtitle: Text(
                      '${a.code} · ${'visites.form.site'.tr()} ${s.code}',
                      style: deMono(context),
                    ),
                    trailing: const Icon(Icons.link_rounded),
                    onTap: () => _link(a, s),
                  ),
          ],
        ),
      ),
    );
  }
}
