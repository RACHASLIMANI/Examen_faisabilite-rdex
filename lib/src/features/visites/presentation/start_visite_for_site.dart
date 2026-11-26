import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../routing/app_routes.dart';
import '../../affaires/domain/entities/affaire.dart';
import '../../auth/presentation/providers/session_controller.dart';
import '../domain/entities/visite.dart';
import '../domain/repositories/visites_repository.dart';
import '../domain/rules/creation_decision.dart';
import 'providers/visites_providers.dart';
import 'widgets/visite_badges.dart';

/// Creates (or reopens) a preliminary visit draft for [affaire]/[site] and
/// opens the editor — same rules as [NewVisiteScreen].
Future<void> startVisiteForAffaireSite(
  BuildContext context,
  WidgetRef ref, {
  required Affaire affaire,
  required Site site,
}) async {
  await ref.read(visitesAccountProvider.future);

  final drafts = ref.read(localVisitesProvider).value ?? const [];
  for (final d in drafts) {
    if (d.context.affaireCode == affaire.code &&
        d.context.siteCode == site.code &&
        d.serverId == null) {
      if (context.mounted) context.push(AppRoutes.visiteEdit(d.localId));
      return;
    }
  }

  final actions = ref.read(visiteActionsProvider.notifier);
  late final CreationKind kind;
  try {
    final existence = await actions.checkExistence(affaire.code, site.code);
    kind = CreationDecision.decide(existence);
  } on VisiteException catch (e) {
    if (!context.mounted) return;
    if (e.messageKey == 'visites.error_network') {
      kind = CreationKind.premiereVisite;
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(visiteErrorText(e))));
      return;
    }
  }

  if (kind == CreationKind.bloquee) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('visites.kind.bloquee'.tr())),
      );
    }
    return;
  }

  final engineer = ref.read(sessionProvider).value;
  try {
    final draft = await actions.create(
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
    if (context.mounted) context.push(AppRoutes.visiteEdit(draft.localId));
  } on Object catch (e) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(visiteErrorText(e))));
  }
}
