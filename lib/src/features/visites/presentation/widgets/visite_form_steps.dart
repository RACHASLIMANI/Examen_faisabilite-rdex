import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../design_system/design_system.dart';
import '../../domain/entities/visite.dart';
import '../../domain/repositories/visites_repository.dart';
import '../../domain/rules/checklist_catalog.dart';
import '../../domain/rules/surface_calculator.dart';
import '../providers/visites_providers.dart';
import 'visite_criteres_step.dart';
import 'visite_inputs.dart';
import 'visite_urgence.dart';

/// Titles of the editor steps (index = step), in the order of the form
/// F5-P1-DEX-3: identification, visit references, attendance, sections 1°
/// to 4°. Section 5° (approval criteria) belongs to the CDE director on the
/// web and has no step here (user decision 2026-11-12): the engineer saves
/// and validates at the end of "Perspectives".
List<String> visiteStepTitles() => [
      'visites.step.generales'.tr(),
      'visites.step.references'.tr(),
      'visites.step.representants'.tr(),
      'visites.step.contexte'.tr(),
      'visites.step.conditions'.tr(),
      'visites.step.dangers'.tr(),
      'visites.step.perspectives'.tr(),
    ];

/// Body of one editor step.
class VisiteStepView extends ConsumerWidget {
  const VisiteStepView({super.key, required this.state, required this.localId});

  final VisiteEditorState state;
  final String localId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(visiteEditorProvider(localId).notifier);
    final f = _Form(state, controller);
    final children = switch (state.step) {
      0 => f.generales(context),
      1 => [...f.references(context), ...f.blocs(context)],
      2 => f.presences(context),
      3 => f.contexte(context),
      4 => f.conditions(context),
      5 => f.dangers(context),
      _ => [
          ...f.perspectives(context),
          const SizedBox(height: DeSpace.lg),
          _Photos(state: state, controller: controller, localId: localId),
          const SizedBox(height: DeSpace.lg),
          VisiteValidationSection(state: state, localId: localId),
        ],
    };
    return DePageBody(
      key: PageStorageKey('visite-step-${state.step}'),
      bottomPadding: DeSpace.xxxl * 2,
      children: [
        if (!state.draft.isEditable) ...[
          DeInfoBanner(
            icon: Icons.lock_outline_rounded,
            message: 'visites.read_only'.tr(),
          ),
          const SizedBox(height: DeSpace.lg),
        ],
        ...children,
      ],
    );
  }
}

class _Form {
  _Form(this.state, this.controller);

  final VisiteEditorState state;
  final VisiteEditorController controller;

  VisiteDraft get d => state.draft;
  bool get enabled => d.isEditable;
  bool get errors => state.showErrors;

  void header(VisiteHeader Function(VisiteHeader h) change) =>
      controller.edit((v) => v.copyWith(header: change(v.header)));

  void row(int index, ChecklistAnswer Function(ChecklistAnswer a) change) =>
      controller.edit((v) {
        final rows = [...v.checklist];
        rows[index] = change(rows[index]);
        return v.copyWith(checklist: rows);
      });

  Widget questionCard(
          BuildContext context, ChecklistQuestion q, List<Widget> fields) =>
      Padding(
        padding: const EdgeInsets.only(bottom: DeSpace.md),
        child: DeCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(q.label, style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: DeSpace.md),
              ...fields,
            ],
          ),
        ),
      );

  // --------------------------------------------- 1 Informations générales

  List<Widget> generales(BuildContext context) {
    final c = d.context;
    final h = d.header;
    void editContext(VisiteContext Function(VisiteContext c) change) =>
        controller.edit((v) => v.copyWith(context: change(v.context)));
    return [
      if (d.urgenceRef != null) ...[
        VisiteUrgenceBanner(draft: d),
        const SizedBox(height: DeSpace.lg),
      ],
      DeCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DeOverline('visites.form.identification'.tr()),
            if (d.numeroLocal != null)
              DeKeyValue(
                label: 'visites.form.numero_local'.tr(),
                value: d.numeroLocal!,
                mono: true,
              ),
            DeKeyValue(
              label: 'visites.form.structure'.tr(),
              value: c.structureName ?? '—',
            ),
            DeKeyValue(
              label: 'visites.form.affaire'.tr(),
              value: c.affaireCode,
              mono: true,
            ),
            if (!d.needsAffaireLink) ...[
              DeKeyValue(
                label: 'visites.form.site'.tr(),
                value: c.siteCode,
                mono: true,
              ),
              DeKeyValue(
                label: 'visites.form.ref_brd'.tr(),
                value: c.refBrd ?? '—',
                mono: true,
              ),
            ],
            DeKeyValue(
              label: 'visites.form.numero'.tr(),
              value: '${d.numeroVisite}',
            ),
          ],
        ),
      ),
      const SizedBox(height: DeSpace.lg),
      // Affair data comes from the server; an emergency report has none
      // yet, so the engineer types it.
      if (d.needsAffaireLink) ...[
        VisiteTextField(
          label: 'visites.form.affaire_title'.tr(),
          hint: 'visites.hint.affaire_title'.tr(),
          value: c.affaireTitle ?? '',
          enabled: enabled,
          onChanged: (v) => editContext((c) => c.copyWith(affaireTitle: v)),
        ),
      ] else
        DeCard(
          child: DeKeyValue(
            label: 'visites.form.affaire_title'.tr(),
            value: c.affaireTitle ?? '—',
          ),
        ),
      const SizedBox(height: DeSpace.lg),
      VisiteTextField(
        label: 'visites.form.ref_lettre'.tr(),
        hint: 'visites.hint.ref_lettre'.tr(),
        value: h.refLettreCommande,
        enabled: enabled,
        onChanged: (v) => header((h) => h.copyWith(refLettreCommande: v)),
      ),
    ];
  }

  // ------------------------------------------------------------ 2 Références

  List<Widget> references(BuildContext context) {
    final h = d.header;
    return [
      DeOverline('visites.form.references'.tr()),
      VisiteTextField(
        label: 'visites.form.latitude'.tr(),
        hint: 'visites.hint.latitude'.tr(),
        value: h.latitude ?? '',
        number: true,
        required: true,
        enabled: enabled,
        showError: errors,
        onChanged: (v) => header((h) => h.copyWith(latitude: v)),
      ),
      VisiteTextField(
        label: 'visites.form.longitude'.tr(),
        hint: 'visites.hint.longitude'.tr(),
        value: h.longitude ?? '',
        number: true,
        required: true,
        enabled: enabled,
        showError: errors,
        onChanged: (v) => header((h) => h.copyWith(longitude: v)),
      ),
      VisiteTextField(
        label: 'visites.form.distance'.tr(),
        hint: 'visites.hint.distance'.tr(),
        value: h.distance ?? '',
        number: true,
        enabled: enabled,
        onChanged: (v) => header((h) => h.copyWith(distance: v)),
      ),
      VisiteDateField(
        label: 'visites.form.date_debut'.tr(),
        hint: 'visites.hint.date_debut'.tr(),
        value: h.dateDebut,
        enabled: enabled,
        showError: errors,
        onChanged: (v) => header((h) => h.copyWith(dateDebut: v)),
      ),
      VisiteDateField(
        label: 'visites.form.date_fin'.tr(),
        hint: 'visites.hint.date_fin'.tr(),
        value: h.dateFin,
        enabled: enabled,
        showError: errors,
        onChanged: (v) => header((h) => h.copyWith(dateFin: v)),
      ),
      if (h.dateDebut != null &&
          h.dateFin != null &&
          h.dateFin!.isBefore(h.dateDebut!))
        Padding(
          padding: const EdgeInsets.only(bottom: DeSpace.md),
          child: DeInfoBanner(
            tone: DeToneKind.warning,
            icon: Icons.warning_amber_rounded,
            message: 'visites.form.date_order'.tr(),
          ),
        ),
      VisiteDurationField(
        label: 'visites.form.duree'.tr(),
        hint: 'visites.hint.duree'.tr(),
        value: h.dureeVisite,
        enabled: enabled,
        showError: errors,
        onChanged: (v) => header((h) => h.copyWith(dureeVisite: v)),
      ),
      if (!d.needsAffaireLink)
        Padding(
          padding: const EdgeInsets.only(bottom: DeSpace.md),
          child: DeKeyValue(
            label: 'visites.form.ref_site'.tr(),
            value: d.context.siteCode,
            mono: true,
          ),
        ),
      VisiteYesNo(
        label: 'visites.form.contraintes'.tr(),
        value: h.contraintesRencontreesOuiNon ??
            (h.contraintesRencontrees.isNotEmpty ? '1' : null),
        enabled: enabled,
        showError: errors,
        onChanged: (v) => header(
          (h) => h.copyWith(
            contraintesRencontreesOuiNon: v,
            contraintesRencontrees: v == '0' ? '' : h.contraintesRencontrees,
          ),
        ),
      ),
      if ((h.contraintesRencontreesOuiNon ??
              (h.contraintesRencontrees.isNotEmpty ? '1' : null)) ==
          '1')
        VisiteTextField(
          label: 'visites.form.contraintes_detail'.tr(),
          hint: 'visites.hint.contraintes'.tr(),
          value: h.contraintesRencontrees,
          maxLines: 4,
          enabled: enabled,
          showError: errors,
          required: true,
          onChanged: (v) =>
              header((h) => h.copyWith(contraintesRencontrees: v)),
        ),
      const SizedBox(height: DeSpace.md),
      DeOverline('visites.step.blocs'.tr()),
    ];
  }

  // ------------------------------------------------------------------ 1 blocs

  List<Widget> blocs(BuildContext context) {
    void setBloc(int i, VisiteBloc Function(VisiteBloc b) change) =>
        controller.edit((v) {
          final list = [...v.blocs];
          list[i] = change(list[i]);
          return v.copyWith(blocs: list);
        });
    return [
      DeInfoBanner(
        icon: Icons.calculate_outlined,
        message: 'visites.form.blocs_help'.tr(),
      ),
      const SizedBox(height: DeSpace.lg),
      for (final (i, b) in d.blocs.indexed)
        Padding(
          padding: const EdgeInsets.only(bottom: DeSpace.md),
          child: DeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DeOverline(
                  '${'visites.form.bloc'.tr()} ${i + 1}',
                  trailing: enabled
                      ? IconButton(
                          tooltip: 'visites.form.remove'.tr(),
                          icon: const Icon(Icons.delete_outline_rounded),
                          onPressed: () => controller.edit(
                            (v) => v.copyWith(blocs: [...v.blocs]..removeAt(i)),
                          ),
                        )
                      : null,
                ),
                VisiteTextField(
                  key: ValueKey('bloc-$i-designation'),
                  label: 'visites.form.designation'.tr(),
                  labelAsPlaceholder: true,
                  value: b.designation,
                  required: true,
                  enabled: enabled,
                  showError: errors,
                  onChanged: (v) =>
                      setBloc(i, (b) => b.copyWith(designation: v)),
                ),
                VisiteOptionField(
                  key: ValueKey('bloc-$i-typologie'),
                  label: 'visites.form.typologie'.tr(),
                  options: typologieSuggestions,
                  // Free text in the backend: the list is only suggestions.
                  allowOther: true,
                  value: b.typologie,
                  required: true,
                  enabled: enabled,
                  showError: errors,
                  onChanged: (v) => setBloc(i, (b) => b.copyWith(typologie: v)),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: DeSpace.md),
                  child: DropdownButtonFormField<String>(
                    // initialValue is read once: rebuild when it changes.
                    key: ValueKey('bloc-$i-type-${b.typeBloc}'),
                    // A new row starts with no type: the label is shown
                    // inside the empty field until one is chosen.
                    initialValue: b.typeBloc.isEmpty ? null : b.typeBloc,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: '${'visites.form.type_bloc'.tr()} *',
                      errorText: errors && b.typeBloc.isEmpty
                          ? 'visites.form.required'.tr()
                          : null,
                    ),
                    items: [
                      DropdownMenuItem(
                        value: BlocTypes.batiment,
                        child: Text('visites.form.batiment'.tr()),
                      ),
                      DropdownMenuItem(
                        value: BlocTypes.autreOuvrage,
                        child: Text('visites.form.autre_ouvrage'.tr()),
                      ),
                    ],
                    onChanged: enabled
                        ? (v) => setBloc(
                              i,
                              (b) => b.copyWith(
                                typeBloc: v ?? b.typeBloc,
                                typeAutreOuvrage: v == BlocTypes.batiment
                                    ? null
                                    : b.typeAutreOuvrage,
                              ),
                            )
                        : null,
                  ),
                ),
                if (b.typeBloc == BlocTypes.autreOuvrage)
                  Padding(
                    padding: const EdgeInsets.only(bottom: DeSpace.md),
                    child: DropdownButtonFormField<String>(
                      initialValue: b.typeAutreOuvrage,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: 'visites.form.type_autre'.tr(),
                      ),
                      items: [
                        for (final t in BlocTypes.autresOuvrages)
                          DropdownMenuItem(value: t, child: Text(t)),
                      ],
                      onChanged: enabled
                          ? (v) => setBloc(
                                i,
                                (b) => b.copyWith(typeAutreOuvrage: v),
                              )
                          : null,
                    ),
                  ),
                VisiteTextField(
                  key: ValueKey('bloc-$i-emprise'),
                  label: _empriseLabel(b),
                  labelAsPlaceholder: true,
                  value: b.emprise,
                  number: true,
                  required: true,
                  enabled: enabled,
                  showError: errors,
                  onChanged: (v) => setBloc(i, (b) => b.copyWith(emprise: v)),
                ),
                VisiteTextField(
                  key: ValueKey('bloc-$i-niveau'),
                  label: b.typeBloc == BlocTypes.autreOuvrage
                      ? 'visites.form.hauteur'.tr()
                      : 'visites.form.niveaux'.tr(),
                  labelAsPlaceholder: true,
                  value: b.niveauBloc,
                  number: true,
                  required: true,
                  enabled: enabled,
                  showError: errors,
                  onChanged: (v) =>
                      setBloc(i, (b) => b.copyWith(niveauBloc: v)),
                ),
                VisiteTextField(
                  key: ValueKey('bloc-$i-nombre'),
                  label: 'visites.form.nombre'.tr(),
                  labelAsPlaceholder: true,
                  value: b.nombreBloc,
                  number: true,
                  required: true,
                  enabled: enabled,
                  showError: errors,
                  onChanged: (v) =>
                      setBloc(i, (b) => b.copyWith(nombreBloc: v)),
                ),
                // Same computation as the backend (see SurfaceCalculator).
                Text(
                  '${'visites.form.surface_row'.tr()} : '
                  '${SurfaceCalculator.format(SurfaceCalculator.rowSurface(b))} m²',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
          ),
        ),
      if (enabled)
        OutlinedButton.icon(
          onPressed: () => controller.edit(
            // No preselected type: the engineer must choose it.
            (v) => v.copyWith(
              blocs: [...v.blocs, const VisiteBloc(typeBloc: '')],
            ),
          ),
          icon: const Icon(Icons.add_rounded),
          label: Text('visites.form.add_bloc'.tr()),
        ),
      const SizedBox(height: DeSpace.lg),
      DeCard(
        child: Column(
          children: [
            DeKeyValue(
              label: 'visites.form.nbre_blocs'.tr(),
              value: '${SurfaceCalculator.totalNombreBloc(d.blocs)}',
            ),
            DeKeyValue(
              label: 'visites.form.surface_totale'.tr(),
              value:
                  '${SurfaceCalculator.format(SurfaceCalculator.totalSurface(d.blocs))} m²',
            ),
          ],
        ),
      ),
    ];
  }

  String _empriseLabel(VisiteBloc b) {
    if (b.typeBloc != BlocTypes.autreOuvrage) {
      return 'visites.form.emprise_moyenne'.tr();
    }
    return b.typeAutreOuvrage == BlocTypes.lineaire
        ? 'visites.form.longueur'.tr()
        : 'visites.form.emprise_base'.tr();
  }

  // -------------------------------------------------------------- 2 présences

  List<Widget> presences(BuildContext context) {
    void setP(int i, VisitePresence Function(VisitePresence p) change) =>
        controller.edit((v) {
          final list = [...v.presences];
          // First keystroke in the blank card creates the person.
          if (i >= list.length) list.add(const VisitePresence());
          list[i] = change(list[i]);
          return v.copyWith(presences: list);
        });
    // An empty list shows one blank card straight away (display only: nothing
    // is stored, and nothing is required, until a field is filled).
    final blank = enabled && d.presences.isEmpty;
    final shown = blank ? const [VisitePresence()] : d.presences;
    return [
      for (final (i, p) in shown.indexed)
        Padding(
          padding: const EdgeInsets.only(bottom: DeSpace.md),
          child: DeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DeOverline(
                  '${'visites.form.presence'.tr()} ${i + 1}',
                  trailing: enabled && !blank
                      ? IconButton(
                          tooltip: 'visites.form.remove'.tr(),
                          icon: const Icon(Icons.delete_outline_rounded),
                          onPressed: () => controller.edit(
                            (v) => v.copyWith(
                              presences: [...v.presences]..removeAt(i),
                            ),
                          ),
                        )
                      : null,
                ),
                for (final (key, label, value, setter) in [
                  (
                    'nom',
                    'visites.form.nom_prenom',
                    p.nomPrenom,
                    (String v) => p.copyWith(nomPrenom: v)
                  ),
                  (
                    'org',
                    'visites.form.organisme',
                    p.organisme,
                    (String v) => p.copyWith(organisme: v)
                  ),
                  (
                    'fct',
                    'visites.form.fonction',
                    p.fonction,
                    (String v) => p.copyWith(fonction: v)
                  ),
                  (
                    'coord',
                    'visites.form.coordonnees',
                    p.coordonnees,
                    (String v) => p.copyWith(coordonnees: v)
                  ),
                ])
                  VisiteTextField(
                    key: ValueKey('presence-$i-$key'),
                    label: label.tr(),
                    hint: label.replaceFirst('.form.', '.hint.').tr(),
                    value: value,
                    required: true,
                    enabled: enabled,
                    showError: errors && !blank,
                    onChanged: (v) => setP(i, (_) => setter(v)),
                  ),
              ],
            ),
          ),
        ),
      if (shown.isEmpty)
        Padding(
          padding: const EdgeInsets.only(bottom: DeSpace.md),
          child: DeInfoBanner(
            icon: Icons.groups_outlined,
            message: 'visites.form.presences_empty'.tr(),
          ),
        ),
      if (enabled)
        OutlinedButton.icon(
          onPressed: () => controller.edit(
            (v) =>
                v.copyWith(presences: [...v.presences, const VisitePresence()]),
          ),
          icon: const Icon(Icons.person_add_alt_1_outlined),
          label: Text('visites.form.add_presence'.tr()),
        ),
    ];
  }

  // ---------------------------------------------------------------- sections

  List<Widget> contexte(BuildContext context) => [
        for (final q in ChecklistCatalog.of(ChecklistSection.contexte))
          questionCard(context, q, [
            VisiteYesNo(
              label: 'visites.form.constat'.tr(),
              value: d.checklist[q.index].appreciation,
              enabled: enabled,
              showError: errors,
              onChanged: (v) =>
                  row(q.index, (a) => a.copyWith(appreciation: v)),
            ),
            VisiteOptionField(
              key: ValueKey('q${q.index}-action'),
              label: 'visites.form.action'.tr(),
              options: q.actionOptions,
              value: d.checklist[q.index].observations ?? '',
              required: true,
              enabled: enabled,
              showError: errors,
              onChanged: (v) =>
                  row(q.index, (a) => a.copyWith(observations: v)),
            ),
          ]),
      ];

  List<Widget> conditions(BuildContext context) {
    final h = d.header;
    return [
      for (final q in ChecklistCatalog.of(ChecklistSection.conditions))
        questionCard(context, q, [
          VisiteYesNoCheck(
            value: d.checklist[q.index].appreciation,
            enabled: enabled,
            showError: errors,
            onChanged: (v) => row(q.index, (a) => a.copyWith(appreciation: v)),
          ),
          if (q.recueilOptions.isNotEmpty)
            VisiteOptionField(
              key: ValueKey('q${q.index}-recueil'),
              label: 'visites.form.recueil'.tr(),
              hint: 'visites.hint.recueil'.tr(),
              options: q.recueilOptions,
              value: d.checklist[q.index].recueilInformations ?? '',
              required: true,
              enabled: enabled,
              showError: errors,
              onChanged: (v) =>
                  row(q.index, (a) => a.copyWith(recueilInformations: v)),
            )
          else
            VisiteTextField(
              key: ValueKey('q${q.index}-recueil'),
              label: 'visites.form.recueil'.tr(),
              hint: 'visites.hint.recueil'.tr(),
              value: d.checklist[q.index].recueilInformations ?? '',
              required: true,
              maxLines: 4,
              enabled: enabled,
              showError: errors,
              onChanged: (v) =>
                  row(q.index, (a) => a.copyWith(recueilInformations: v)),
            ),
          if (q.observationOptions.isNotEmpty)
            VisiteOptionField(
              key: ValueKey('q${q.index}-obs'),
              label: 'visites.form.observation'.tr(),
              hint: 'visites.hint.observation'.tr(),
              options: q.observationOptions,
              value: d.checklist[q.index].observations ?? '',
              required: true,
              enabled: enabled,
              showError: errors,
              onChanged: (v) =>
                  row(q.index, (a) => a.copyWith(observations: v)),
            )
          else
            VisiteTextField(
              key: ValueKey('q${q.index}-obs'),
              label: 'visites.form.observation'.tr(),
              hint: 'visites.hint.observation'.tr(),
              value: d.checklist[q.index].observations ?? '',
              required: true,
              maxLines: 4,
              enabled: enabled,
              showError: errors,
              onChanged: (v) =>
                  row(q.index, (a) => a.copyWith(observations: v)),
            ),
        ]),
      DeCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'visites.form.autres'.tr(),
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: DeSpace.md),
            VisiteTextField(
              label: 'visites.form.recueil'.tr(),
              hint: 'visites.hint.recueil'.tr(),
              value: h.autreRecueilInformations,
              maxLines: 4,
              enabled: enabled,
              onChanged: (v) =>
                  header((h) => h.copyWith(autreRecueilInformations: v)),
            ),
            VisiteTextField(
              label: 'visites.form.observation'.tr(),
              hint: 'visites.hint.observation'.tr(),
              value: h.autreObservation,
              maxLines: 4,
              enabled: enabled,
              onChanged: (v) => header((h) => h.copyWith(autreObservation: v)),
            ),
          ],
        ),
      ),
    ];
  }

  List<Widget> dangers(BuildContext context) => [
        for (final q in ChecklistCatalog.of(ChecklistSection.dangers))
          questionCard(context, q, [
            VisiteYesNoCheck(
              label: 'visites.form.reponse'.tr(),
              value: d.checklist[q.index].appreciation,
              enabled: enabled,
              showError: errors,
              onChanged: (v) =>
                  row(q.index, (a) => a.copyWith(appreciation: v)),
            ),
            VisiteTextField(
              key: ValueKey('q${q.index}-element'),
              label: 'visites.form.element'.tr(),
              hint: 'visites.hint.element'.tr(),
              value: d.checklist[q.index].elementConcerne ?? '',
              required: true,
              enabled: enabled,
              showError: errors,
              onChanged: (v) =>
                  row(q.index, (a) => a.copyWith(elementConcerne: v)),
            ),
            VisiteTextField(
              key: ValueKey('q${q.index}-ref'),
              label: 'visites.form.localisation'.tr(),
              hint: 'visites.hint.localisation'.tr(),
              value: d.checklist[q.index].refLocalisation ?? '',
              required: true,
              enabled: enabled,
              showError: errors,
              onChanged: (v) =>
                  row(q.index, (a) => a.copyWith(refLocalisation: v)),
            ),
            VisiteTextField(
              key: ValueKey('q${q.index}-desc'),
              label: 'visites.form.observation'.tr(),
              hint: 'visites.hint.description'.tr(),
              value: d.checklist[q.index].observations ?? '',
              required: true,
              maxLines: 5,
              enabled: enabled,
              showError: errors,
              onChanged: (v) =>
                  row(q.index, (a) => a.copyWith(observations: v)),
            ),
          ]),
      ];

  List<Widget> perspectives(BuildContext context) => [
        for (final q in ChecklistCatalog.of(ChecklistSection.perspectives))
          questionCard(context, q, [
            VisiteYesNo(
              label: 'visites.form.appreciation'.tr(),
              value: d.checklist[q.index].appreciation,
              enabled: enabled,
              showError: errors,
              onChanged: (v) =>
                  row(q.index, (a) => a.copyWith(appreciation: v)),
            ),
            VisiteTextField(
              key: ValueKey('q${q.index}-reco'),
              label: 'visites.form.recommandation'.tr(),
              hint: 'visites.hint.recommandation'.tr(),
              value: d.checklist[q.index].recommendations ?? '',
              required: true,
              maxLines: 5,
              enabled: enabled,
              showError: errors,
              onChanged: (v) =>
                  row(q.index, (a) => a.copyWith(recommendations: v)),
            ),
          ]),
        VisiteTextField(
          label: 'visites.form.autre_commentaire'.tr(),
          hint: 'visites.hint.autre_commentaire'.tr(),
          value: d.header.autrePerspectif,
          maxLines: 6,
          enabled: enabled,
          onChanged: (v) => header((h) => h.copyWith(autrePerspectif: v)),
        ),
      ];
}

/// Step 8: the two report photos and their comments.
class _Photos extends ConsumerStatefulWidget {
  const _Photos({
    required this.state,
    required this.controller,
    required this.localId,
  });

  final VisiteEditorState state;
  final VisiteEditorController controller;
  final String localId;

  @override
  ConsumerState<_Photos> createState() => _PhotosState();
}

class _PhotosState extends ConsumerState<_Photos> {
  bool _busy = false;

  Future<void> _pick(int slot, ImageSource source) async {
    setState(() => _busy = true);
    try {
      final file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 80,
      );
      if (file == null || !mounted) return;
      final path = await ref
          .read(visitesRepositoryProvider)
          .storePhoto(widget.localId, slot, file.path);
      if (!mounted) return;
      final photo = VisitePhoto(localPath: path, changed: true);
      widget.controller.edit(
        (v) =>
            slot == 1 ? v.copyWith(photo1: photo) : v.copyWith(photo2: photo),
      );
    } on Object catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e is VisiteException
                ? e.messageKey.tr()
                : 'visites.photo_error'.tr(),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.state.draft;
    final enabled = d.isEditable && !_busy;
    Widget slot(int n, VisitePhoto photo, String comment) {
      final local = photo.localPath;
      final preview = local != null && File(local).existsSync()
          ? Image.file(File(local), fit: BoxFit.cover)
          : photo.remoteUrl != null
              ? Image.network(
                  photo.remoteUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.broken_image_outlined, size: 40),
                )
              : const Icon(Icons.add_a_photo_outlined, size: 40);
      return Padding(
        padding: const EdgeInsets.only(bottom: DeSpace.lg),
        child: DeCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DeOverline('${'visites.form.photo'.tr()} $n'),
              ClipRRect(
                borderRadius: DeRadius.cardAll,
                child: AspectRatio(
                  aspectRatio: 4 / 3,
                  child: ColoredBox(
                    color:
                        Theme.of(context).colorScheme.surfaceContainerHighest,
                    child: Center(child: preview),
                  ),
                ),
              ),
              const SizedBox(height: DeSpace.md),
              Wrap(
                spacing: DeSpace.sm,
                runSpacing: DeSpace.sm,
                children: [
                  OutlinedButton.icon(
                    onPressed:
                        enabled ? () => _pick(n, ImageSource.camera) : null,
                    icon: const Icon(Icons.photo_camera_outlined),
                    label: Text('visites.form.camera'.tr()),
                  ),
                  OutlinedButton.icon(
                    onPressed:
                        enabled ? () => _pick(n, ImageSource.gallery) : null,
                    icon: const Icon(Icons.photo_library_outlined),
                    label: Text('visites.form.gallery'.tr()),
                  ),
                  if (!photo.isEmpty)
                    TextButton.icon(
                      onPressed: enabled
                          ? () => widget.controller.edit(
                                (v) => n == 1
                                    ? v.copyWith(
                                        photo1:
                                            const VisitePhoto(changed: true),
                                      )
                                    : v.copyWith(
                                        photo2:
                                            const VisitePhoto(changed: true),
                                      ),
                              )
                          : null,
                      icon: const Icon(Icons.delete_outline_rounded),
                      label: Text('visites.form.remove'.tr()),
                    ),
                ],
              ),
              const SizedBox(height: DeSpace.md),
              VisiteTextField(
                key: ValueKey('photo-$n-comment'),
                label: 'visites.form.commentaire'.tr(),
                hint: 'visites.hint.commentaire'.tr(),
                value: comment,
                maxLines: 5,
                enabled: d.isEditable,
                onChanged: (v) => widget.controller.edit(
                  (x) => x.copyWith(
                    header: n == 1
                        ? x.header.copyWith(commentaire1: v)
                        : x.header.copyWith(commentaire2: v),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DeInfoBanner(
          icon: Icons.photo_outlined,
          message: 'visites.form.photos_help'.tr(),
        ),
        const SizedBox(height: DeSpace.lg),
        slot(1, d.photo1, d.header.commentaire1),
        slot(2, d.photo2, d.header.commentaire2),
      ],
    );
  }
}
