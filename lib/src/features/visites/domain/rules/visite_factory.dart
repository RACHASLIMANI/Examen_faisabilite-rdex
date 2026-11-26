import '../entities/visite.dart';
import 'checklist_catalog.dart';

abstract final class VisiteFactory {
  /// Section 2° rows carry an `appreciation` the template does not print but
  /// the engineer validation requires: it stores the row check box
  /// ('1' checked / '0' unchecked), so it starts at '0'.
  static List<ChecklistAnswer> emptyChecklist() => [
        for (final q in ChecklistCatalog.questions)
          q.section == ChecklistSection.conditions
              ? const ChecklistAnswer(appreciation: '0')
              : const ChecklistAnswer(),
      ];

  /// Pads or truncates a checklist to the 21 positional rows.
  static List<ChecklistAnswer> normalizeChecklist(List<ChecklistAnswer> rows) {
    final empty = emptyChecklist();
    return [
      for (var i = 0; i < ChecklistCatalog.length; i++)
        i < rows.length ? rows[i] : empty[i],
    ];
  }

  static VisiteDraft newDraft({
    required String localId,
    required VisiteContext context,
    required DateTime now,
    int numeroVisite = 1,
    VisitePrefill? prefill,
  }) {
    return VisiteDraft(
      localId: localId,
      context: context.copyWith(
        clientName: context.clientName ?? prefill?.clientName,
        operationTitle: context.operationTitle ?? prefill?.operationTitle,
        refBrd: context.refBrd ?? prefill?.refBrd,
      ),
      createdAt: now,
      updatedAt: now,
      numeroVisite: numeroVisite,
      header: VisiteHeader(
        dateDebut: DateTime(now.year, now.month, now.day),
        distance: prefill?.distance,
        latitude: prefill?.latitude,
        longitude: prefill?.longitude,
      ),
      blocs: prefill?.blocs ?? const [],
      checklist: emptyChecklist(),
    );
  }
}
