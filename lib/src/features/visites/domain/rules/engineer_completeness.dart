import '../entities/visite.dart';
import 'checklist_catalog.dart';

/// Steps reported by the backend engineer validation
/// (`VisitePreliminaireController::validerIngenieur`, `data.step`).
enum CompletenessStep {
  /// 2 — GPS, dates, duration, and the 5 fields of every bloc.
  identification(2),

  /// 3 — name, organisation, function and contact of every attendee.
  presences(3),

  /// 4 — section 1°: Constat + Action on the 6 rows.
  contexte(4),

  /// 5 — section 2°: check box + Recueil + Observation on the 6 rows.
  conditions(5),

  /// 6 — section 3°: element, location, OUI/NON, description on the 5 rows.
  dangers(6),

  /// 7 — section 4°: Appréciation + Recommandation on the 4 rows.
  perspectives(7);

  const CompletenessStep(this.backendStep);

  final int backendStep;

  static CompletenessStep? fromBackend(Object? step) {
    final value = step is int ? step : int.tryParse('$step');
    for (final s in values) {
      if (s.backendStep == value) return s;
    }
    return null;
  }
}

/// Local mirror of the backend completeness check, run before the
/// validation request so the engineer sees the missing step offline. The
/// server answer stays authoritative.
///
/// PHP `== null` is true for null and the empty string, so blank text counts
/// as missing while '0' (NON / unchecked) is a valid answer.
abstract final class EngineerCompleteness {
  /// First incomplete step, or null when the visit can be validated.
  static CompletenessStep? firstMissing(VisiteDraft visite) {
    final h = visite.header;
    if (_blank(h.latitude) ||
        _blank(h.longitude) ||
        h.dateDebut == null ||
        h.dateFin == null ||
        _blank(h.dureeVisite) ||
        _blank(h.contraintesRencontreesOuiNon) ||
        (h.contraintesRencontreesOuiNon == '1' &&
            _blank(h.contraintesRencontrees))) {
      return CompletenessStep.identification;
    }
    for (final b in visite.blocs) {
      if (_blank(b.designation) ||
          _blank(b.niveauBloc) ||
          _blank(b.typologie) ||
          // Mobile rule: a row added on the device starts without a type.
          _blank(b.typeBloc) ||
          _blank(b.nombreBloc) ||
          _blank(b.emprise)) {
        return CompletenessStep.identification;
      }
    }
    for (final p in visite.presences) {
      if (_blank(p.nomPrenom) ||
          _blank(p.organisme) ||
          _blank(p.fonction) ||
          _blank(p.coordonnees)) {
        return CompletenessStep.presences;
      }
    }
    final rows = visite.checklist;
    if (rows.length < ChecklistCatalog.length) return CompletenessStep.contexte;

    bool missing(
      ChecklistSection section,
      bool Function(ChecklistAnswer) incomplete,
    ) {
      final (from, to) = ChecklistCatalog.ranges[section]!;
      for (var i = from; i <= to; i++) {
        if (incomplete(rows[i])) return true;
      }
      return false;
    }

    if (missing(
      ChecklistSection.contexte,
      (a) => _blank(a.appreciation) || _blank(a.observations),
    )) {
      return CompletenessStep.contexte;
    }
    if (missing(
      ChecklistSection.conditions,
      (a) =>
          _blank(a.appreciation) ||
          _blank(a.recueilInformations) ||
          _blank(a.observations),
    )) {
      return CompletenessStep.conditions;
    }
    if (missing(
      ChecklistSection.dangers,
      (a) =>
          _blank(a.appreciation) ||
          _blank(a.elementConcerne) ||
          _blank(a.refLocalisation) ||
          _blank(a.observations),
    )) {
      return CompletenessStep.dangers;
    }
    if (missing(
      ChecklistSection.perspectives,
      (a) => _blank(a.appreciation) || _blank(a.recommendations),
    )) {
      return CompletenessStep.perspectives;
    }
    return null;
  }

  /// Every incomplete step (summary of the "Critères de validation" step).
  static Set<CompletenessStep> missingSteps(VisiteDraft visite) {
    final missing = <CompletenessStep>{};
    var probe = visite;
    // Each pass reports the first missing step; neutralize it and go on.
    for (var i = 0; i < CompletenessStep.values.length; i++) {
      final step = firstMissing(probe);
      if (step == null) break;
      missing.add(step);
      probe = _filled(probe, step);
    }
    return missing;
  }

  /// [visite] with [step] made complete (placeholder values, local use).
  static VisiteDraft _filled(VisiteDraft visite, CompletenessStep step) {
    const x = 'x';
    ChecklistAnswer full(ChecklistAnswer a) => a.copyWith(
          appreciation: _blank(a.appreciation) ? x : a.appreciation,
          recueilInformations: x,
          recommendations: x,
          observations: x,
          elementConcerne: x,
          refLocalisation: x,
        );
    List<ChecklistAnswer> rows(ChecklistSection section) {
      final (from, to) = ChecklistCatalog.ranges[section]!;
      final padded = [
        ...visite.checklist,
        for (var i = visite.checklist.length; i < ChecklistCatalog.length; i++)
          const ChecklistAnswer(),
      ];
      return [
        for (var i = 0; i < padded.length; i++)
          i >= from && i <= to ? full(padded[i]) : padded[i],
      ];
    }

    return switch (step) {
      CompletenessStep.identification => visite.copyWith(
          header: visite.header.copyWith(
            latitude: x,
            longitude: x,
            dateDebut: visite.header.dateDebut ?? DateTime(2000),
            dateFin: visite.header.dateFin ?? DateTime(2000),
            dureeVisite: x,
            contraintesRencontreesOuiNon: '0',
          ),
          blocs: const [],
        ),
      CompletenessStep.presences => visite.copyWith(presences: const []),
      CompletenessStep.contexte =>
        visite.copyWith(checklist: rows(ChecklistSection.contexte)),
      CompletenessStep.conditions =>
        visite.copyWith(checklist: rows(ChecklistSection.conditions)),
      CompletenessStep.dangers =>
        visite.copyWith(checklist: rows(ChecklistSection.dangers)),
      CompletenessStep.perspectives =>
        visite.copyWith(checklist: rows(ChecklistSection.perspectives)),
    };
  }

  static bool _blank(String? value) => value == null || value.trim().isEmpty;
}
