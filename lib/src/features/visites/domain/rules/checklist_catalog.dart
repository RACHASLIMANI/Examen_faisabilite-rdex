/// The 21 engineer checklist questions of the preliminary visit report, in
/// the exact order the RDEX backend matches them (`ChecklistPoint` ids 1–21,
/// `VisitePreliminaireController::store`, rows read by position).
///
/// Labels and dropdown values are copied verbatim from the official form
/// `F5-P1-DEX-3` (Word content controls) and the backend template
/// `visite-preliminaire-v2.blade.php`. Do not edit them without a new
/// version of the form. Section 1° labels 1 and 2 use the exact wording
/// supplied by the user on 2026-11-12.
library;

/// The four engineer sections of the report.
enum ChecklistSection {
  /// 1° Contexte de la Prestation & Exigences Client — Constat + Action.
  contexte,

  /// 2° Conditions Générales de l'Ouvrage — case cochée + Recueil + Observation.
  conditions,

  /// 3° Situation(s) Dangereuse(s) — Élément, Localisation, OUI/NON, Description.
  dangers,

  /// 4° Perspectives du CDE — Appréciation + Recommandation.
  perspectives,
}

class ChecklistQuestion {
  const ChecklistQuestion({
    required this.index,
    required this.section,
    required this.label,
    this.actionOptions = const [],
    this.recueilOptions = const [],
    this.observationOptions = const [],
  });

  /// Position in the `checkList` array (0–20).
  final int index;
  final ChecklistSection section;
  final String label;

  /// Section 1° "Action à engager en cas de non-conformité" (→ observations).
  final List<String> actionOptions;

  /// Section 2° "Recueil d'informations" (→ recueil_informations).
  final List<String> recueilOptions;

  /// Section 2° "Observation" (→ observations).
  final List<String> observationOptions;
}

abstract final class ChecklistCatalog {
  static const int length = 21;

  /// Engineer completeness groups of `validerIngenieur` (ids 1-6, 7-12,
  /// 13-17, 18-21) as 0-based index ranges.
  static const Map<ChecklistSection, (int, int)> ranges = {
    ChecklistSection.contexte: (0, 5),
    ChecklistSection.conditions: (6, 11),
    ChecklistSection.dangers: (12, 16),
    ChecklistSection.perspectives: (17, 20),
  };

  static List<ChecklistQuestion> of(ChecklistSection section) => [
        for (final q in questions)
          if (q.section == section) q
      ];

  static const String neant = 'Néant';

  static const List<ChecklistQuestion> questions = [
    // 1° — Contexte de la Prestation & Exigences Client.
    ChecklistQuestion(
      index: 0,
      section: ChecklistSection.contexte,
      label: 'Eligibilité du client à remplir les conditions nécessaires '
          'pour bénéficier des services du CDE-CTC.',
      actionOptions: [
        neant,
        'Notification du demandeur pour reformuler la demande par la '
            'structure compétente (MO, MO Délégué, Propriétaire Légal,...',
        'Instance Recevabilité Administrative : Notification du Client pour '
            'Complément Dossier Administratif',
      ],
    ),
    ChecklistQuestion(
      index: 1,
      section: ChecklistSection.contexte,
      label: 'Cohérence entre les attentes client exprimées lors de la '
          'VP avec les conditions observées sur Site.',
      actionOptions: _actionsReformulation,
    ),
    ChecklistQuestion(
      index: 2,
      section: ChecklistSection.contexte,
      label: 'Cohérence de la commande et sa motivation avec la prestation '
          'attendue du CDE',
      actionOptions: _actionsReformulation,
    ),
    ChecklistQuestion(
      index: 3,
      section: ChecklistSection.contexte,
      label: 'Faisabilité de la prestation selon son étendue, sa portée et '
          'son contexte.',
      actionOptions: [
        neant,
        "Notification Client des Limites de l'Intervention du CDE/P1-DEX",
        "Notification Client pour Revue de l'Etendue de la Commande",
        "Notification Agence CTC-Collecte d'Informationd/Projet Contrôlé",
      ],
    ),
    ChecklistQuestion(
      index: 4,
      section: ChecklistSection.contexte,
      label: 'Conformité de la nomenclature des ouvrages par rapport à la '
          'lettre de commande / BRD.',
      actionOptions: [
        neant,
        'Client Public : Notification pour Revue Nomenclature Effective des '
            'Ouvrages et pour Revue BRD/Commande',
        'Client Privé : Etabilr un PV sur Site avec le Client Confirmant la '
            'Nomenclature Effective des Ouvrages / Revue BRD',
      ],
    ),
    ChecklistQuestion(
      index: 5,
      section: ChecklistSection.contexte,
      label: 'Conformité des surfaces indiquées sur le BRD transmis des '
          'Ouvrages / des Blocs / des Terrasses, objet de la commande.',
      actionOptions: [
        neant,
        'Client Public : Notification signalant la surface calculée par le '
            "CDE pour Approbation (Cas où l'impact de l'écart du FF est "
            "supérieur à 01 Jr/Cas Si la surface n'est pas indiquée sur BRD)",
        'Client Privé : Etabilr un PV sur Site avec le Client rectifiant la '
            "surface calculée en conformité avec l'Existant/ Revue BRD",
      ],
    ),

    // 2° — Conditions Générales de l'Ouvrage / des Blocs / des Terrasses.
    ChecklistQuestion(
      index: 6,
      section: ChecklistSection.conditions,
      label: "Etat de l'Ouvrage Existant (Gros Œuvres)",
      recueilOptions: ['Achevé', "Travaux à l'Arrêt", 'Travaux en Cours'],
      observationOptions: [
        '100 %',
        'AU PLUS 90 %',
        'AU PLUS 80 %',
        'AU PLUS 70 %',
        'AU PLUS 60 %',
        'AU PLUS 50 %',
        'AU PLUS 40 %',
        'AU PLUS 30 %',
        'AU PLUS 20 %',
        'AU PLUS 10 %',
        'AU PLUS 5%',
      ],
    ),
    ChecklistQuestion(
      index: 7,
      section: ChecklistSection.conditions,
      label: 'Historique sur les Interventions Précédentes (CTC ou autres '
          'intervenants)',
    ),
    ChecklistQuestion(
      index: 8,
      section: ChecklistSection.conditions,
      label: 'Typologie du Système Structurel et Nature des Matériaux '
          'Constitutifs',
    ),
    ChecklistQuestion(
      index: 9,
      section: ChecklistSection.conditions,
      label: 'Typologie des Eléments Secondaires et Nature des Matériaux '
          'Constitutifs',
    ),
    ChecklistQuestion(
      index: 10,
      section: ChecklistSection.conditions,
      label: 'Typologie des Eléments Accessoires et Nature des Matériaux '
          'Constitutifs',
    ),
    ChecklistQuestion(
      index: 11,
      section: ChecklistSection.conditions,
      label: "Typologie des Eléments de Protection (Système d'Etanchéité - "
          'Clos et Couvert)',
    ),

    // 3° — Condition(s) et/ou Situation(s) Dangereuse(s) Constatées.
    ChecklistQuestion(
      index: 12,
      section: ChecklistSection.dangers,
      label: "S'agit-il d'un cas nécessitant des mesures d'urgence",
    ),
    ChecklistQuestion(
      index: 13,
      section: ChecklistSection.dangers,
      label: "S'agit-il d'un cas nécessitant Mise Hors Usage",
    ),
    ChecklistQuestion(
      index: 14,
      section: ChecklistSection.dangers,
      label: "S'agit-il d'un cas d'instabilité Externe (Locale / Globale)",
    ),
    ChecklistQuestion(
      index: 15,
      section: ChecklistSection.dangers,
      label: "S'agit-il d'un aléa lié au sol",
    ),
    ChecklistQuestion(
      index: 16,
      section: ChecklistSection.dangers,
      label: "S'agit-il d'une menace émanant des [Constructions - Ouvrages - "
          'Réseaux] Mitoyens',
    ),

    // 4° — Perspectives du CDE en Matière de Planification et d'Investigation.
    ChecklistQuestion(
      index: 17,
      section: ChecklistSection.perspectives,
      label: "S'agit-il d'un cas nécessitant la levée de contraintes "
          'rencontrées (à préciser)',
    ),
    ChecklistQuestion(
      index: 18,
      section: ChecklistSection.perspectives,
      label: "D'autres visites complémentaires sont-elles nécessaire pour "
          'statuer sur la recevabilité',
    ),
    ChecklistQuestion(
      index: 19,
      section: ChecklistSection.perspectives,
      label: "S'agit-il d'un cas nécessitant une demande d'assistance "
          'technique',
    ),
    ChecklistQuestion(
      index: 20,
      section: ChecklistSection.perspectives,
      label: "S'agit-il d'un cas nécessitant une orientation de la DDE",
    ),
  ];

  static const List<String> _actionsReformulation = [
    neant,
    'Notification Client pour Reformuler la Commande en Conformité avec le '
        'Contexte',
    'Etablir un PV de Revue des Exigences client pour Reformulation de la '
        'Commande',
  ];

  /// Section 5° criteria (director checklist, `ChecklistPoint` ids 23–27),
  /// printed read-only on the report.
  static const List<String> criteresDirecteur = [
    '1.  Faisabilité de la Prestation',
    "2.  Identification, Caractérisation et Typologie de l'ouvrage",
    "3.  Pertinence des Mesures d'Urgence",
    '4.  Pertinence de la Mise Hors Usage',
  ];

  /// Number of blocs of the Word form ("NBR BLOCS" list: 1–30).
  static const int maxBlocsWordList = 30;
}

/// Typologies suggested by the annex column title ("Béton Armé, Charpente
/// Métallique, Maçonnerie,..."); the field stays free text as in the backend.
const List<String> typologieSuggestions = [
  'Béton Armé',
  'Charpente Métallique',
  'Maçonnerie',
];
