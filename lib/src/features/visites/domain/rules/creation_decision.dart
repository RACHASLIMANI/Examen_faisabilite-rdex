import '../entities/visite.dart';

/// The three creation cases of `VisitePreliminaireController::store`.
enum CreationKind {
  /// No report for this affair/site yet: `NumeroVisite = 1`.
  premiereVisite,

  /// A report exists and the latest central opinion (`FavisSrvCtrl`) is
  /// `Défavorable`: a new version `NumeroVisite + 1` is allowed.
  nouvelleVersion,

  /// A report exists and the central opinion is not `Défavorable`: the
  /// server refuses a second report ("…existe pour cette affaire").
  bloquee,
}

abstract final class CreationDecision {
  static const String avisDefavorable = 'Défavorable';

  static CreationKind decide(VisiteExistence existence) {
    if (!existence.exists) return CreationKind.premiereVisite;
    return existence.avisCentral == avisDefavorable
        ? CreationKind.nouvelleVersion
        : CreationKind.bloquee;
  }
}
