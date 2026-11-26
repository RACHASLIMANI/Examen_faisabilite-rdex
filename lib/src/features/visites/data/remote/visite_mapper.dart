import '../../domain/entities/visite.dart';
import '../../domain/rules/surface_calculator.dart';
import '../../domain/rules/visite_factory.dart';

/// Converts RDEX API payloads to domain objects and back. Every key below is
/// copied from the backend (`VisitePreliminaireController`, resources
/// `VisitePreliminaireResource`, `FormulaireResource`, `PresenceResource`,
/// `OuvrageBlocResource`, `CheckListFormulaireResource`, `AffaireResource`).
/// Misspellings (`longetude`, `autre_recueil_infomations`,
/// `coordinatesRecontrees`) are the real keys.
abstract final class VisiteMapper {
  // ---------------------------------------------------------------- reading

  /// `VisitePreliminaireResource` → list row.
  static VisiteSummary summary(Map<String, dynamic> json) {
    final affaire = _map(json['affaire']);
    final structure = _map(json['structure']);
    return VisiteSummary(
      id: _int(json['id']) ?? 0,
      encryptId: _text(json['encrypt_id']) ?? '',
      affaireCode: _text(json['code_affaire']) ?? '',
      siteCode: _text(json['code_site']) ?? '',
      status: _status(
        engineerValidated: json['validation_ingénieur'] == 'Validée',
        director: json['validation_directeur'],
      ),
      numeroVisite: _int(json['numeroVisite']) ?? 1,
      affaireTitle: _text(affaire?['intituleAffaire']),
      clientName: _text(affaire?['maitreOuvrage']),
      structureName: _text(structure?['nom_ag']),
      dateCreation: _text(json['date_creation']),
      dateDebut: _text(json['date_debutV_reel']),
      dateFin: _text(json['date_finV_reel']),
      recevabilite: _text(json['recevabilite_affaire']),
    );
  }

  /// Laravel paginated collection `{data, meta{current_page,last_page,total}}`.
  static VisitePage page(Map<String, dynamic> json) {
    final meta = _map(json['meta']) ?? const <String, dynamic>{};
    final rows = json['data'];
    return VisitePage(
      items: [
        if (rows is List)
          for (final row in rows)
            if (row is Map<String, dynamic>) summary(row),
      ],
      page: _int(meta['current_page']) ?? 1,
      lastPage: _int(meta['last_page']) ?? 1,
      total: _int(meta['total']) ?? 0,
    );
  }

  /// `visite-preliminaire-exists` → `data`.
  static VisiteExistence existence(Map<String, dynamic> data) =>
      VisiteExistence(
        exists: data['exists'] == true,
        avisCentral: _text(data['avisCentrel']),
        lastChangement: _text(data['lastChangement']) ?? 'ATT',
      );

  /// `visite-preliminaire/{affaire}/{site}` (not wrapped). `ouvrage` is the
  /// raw `RDEX_ouvrages` row ('' when missing); `client` a ClientResource.
  static VisitePrefill prefill(Map<String, dynamic> json) {
    final ouvrage = _map(json['ouvrage']);
    final client = _map(json['client']);
    final demande = _map(json['demande']);
    final loc = _map(json['localisation']) ?? _map(ouvrage?['localisation']);
    return VisitePrefill(
      blocs: _list(json['blocs']).map(bloc).toList(),
      clientName: _text(client?['nomPrenom']) ?? _text(client?['raisonSocial']),
      operationTitle:
          _text(ouvrage?['intitule']) ?? _text(demande?['intitule_affaire']),
      refBrd: _text(ouvrage?['id']),
      distance: _text(ouvrage?['distance_site_cde']),
      localisation: _text(loc?['adresse']),
      latitude: _text(loc?['latitude']),
      longitude: _text(loc?['longetude']) ?? _text(loc?['longitude']),
    );
  }

  static VisiteBloc bloc(Map<String, dynamic> json) {
    final typeBloc = _text(json['typeBloc']);
    return VisiteBloc(
      designation: _text(json['designation']) ?? '',
      typologie: _text(json['typologie']) ?? '',
      emprise: _text(json['emprise']) ?? '',
      niveauBloc: _text(json['niveauBloc']) ?? '',
      nombreBloc: _text(json['nombreBloc']) ?? '',
      typeBloc: typeBloc == null || typeBloc == BlocTypes.batiment
          ? BlocTypes.batiment
          : BlocTypes.autreOuvrage,
      typeAutreOuvrage: _text(json['typeAutreOuvrage']),
    );
  }

  static VisitePresence presence(Map<String, dynamic> json) => VisitePresence(
        nomPrenom: _text(json['nomPrenom']) ?? '',
        organisme: _text(json['organisme']) ?? '',
        fonction: _text(json['fonction']) ?? '',
        coordonnees: _text(json['coordonnees']) ?? '',
        email: _text(json['email']) ?? '',
        tel: _text(json['tel']) ?? '',
      );

  static ChecklistAnswer answer(Map<String, dynamic> json) => ChecklistAnswer(
        appreciation: _text(json['appreciation']),
        recueilInformations: _text(json['recueil_informations']),
        recommendations: _text(json['recommendations']),
        observations: _text(json['observations']),
        elementConcerne: _text(json['element_concerne']),
        refLocalisation: _text(json['ref_localisation']),
      );

  /// `visite-preliminaire/edit/{encId}` → `data` merged into a local draft.
  static VisiteDraft fromEdit({
    required Map<String, dynamic> data,
    required String localId,
    required VisiteContext context,
    required DateTime now,
  }) {
    final f = _map(data['formulaire']) ?? const <String, dynamic>{};
    return VisiteDraft(
      localId: localId,
      context: context,
      createdAt: now,
      updatedAt: now,
      numeroVisite: _int(f['numeroVisite']) ?? 1,
      header: VisiteHeader(
        dateDebut: _date(f['dateDebut']),
        dateFin: _date(f['dateFin']),
        dureeVisite: _text(f['dureeVisite']),
        latitude: _text(f['latitude']),
        longitude: _text(f['longitude']),
        distance: _text(f['distance']),
        contraintesRencontrees: _text(f['coordinatesRecontrees']) ?? '',
        contraintesRencontreesOuiNon: () {
          final detail = _text(f['coordinatesRecontrees']);
          if (detail == null) return null;
          return detail.isEmpty ? '0' : '1';
        }(),
        refLettreCommande: _text(f['ref_lettre_commande']) ?? '',
        autreRecueilInformations: _text(f['autre_recueil_infomations']) ?? '',
        autreObservation: _text(f['autre_observation']) ?? '',
        autrePerspectif: _text(f['autre_perspectif']) ?? '',
        commentaire1: _text(f['commentaire_1']) ?? '',
        commentaire2: _text(f['commentaire_2']) ?? '',
      ),
      presences: _list(data['presences']).map(presence).toList(),
      blocs: _list(data['blocs']).map(bloc).toList(),
      checklist: VisiteFactory.normalizeChecklist(
        _list(data['checkList']).map(answer).toList(),
      ),
      checklistDirecteur:
          _list(data['checkListDirecteur']).map(answer).toList(),
      photo1: VisitePhoto(remoteUrl: _text(f['previewUrl'])),
      photo2: VisitePhoto(remoteUrl: _text(f['previewUrl1'])),
      serverId: _int(f['id']),
      encryptId: _text(f['encrypt_id']),
      status: _status(
        engineerValidated: '${f['validation_ingénieur']}' == '1',
        director: f['validation_directeur'],
      ),
      syncState: VisiteSyncState.synced,
      lastSyncedAt: now,
      dateValidationIngenieur: _text(f['date_validation_ingénieur']),
      validationIngenieurName: _text(f['matricule_validation_ingenieur']),
      dateReponseDirecteur: _text(f['date_reponse_directeur']),
      validationDirecteurName: _text(f['matricule_directeur']),
      commentairesDirecteur: _text(f['commentaires_directeur']),
      recevabiliteCode: _text(f['recevabilite_affaire_code']),
    );
  }

  /// Validation state from the backend columns.
  static VisiteStatus _status({
    required bool engineerValidated,
    required Object? director,
  }) {
    final decision = '${director ?? ''}';
    if (decision == 'Validée') return VisiteStatus.approuvee;
    if (decision == 'Rejetée') return VisiteStatus.rejetee;
    return engineerValidated ? VisiteStatus.aValider : VisiteStatus.brouillon;
  }

  // ---------------------------------------------------------------- writing

  /// Text fields of the store/update multipart body. Every checklist row
  /// sends all its keys: the backend matches rows by position, and the
  /// global `ConvertEmptyStringsToNull` middleware turns '' back into null.
  static List<MapEntry<String, String>> fields(
    VisiteDraft visite, {
    required bool update,
  }) {
    final h = visite.header;
    final fields = <MapEntry<String, String>>[
      MapEntry('affaire', visite.context.affaireCode),
      MapEntry('site', visite.context.siteCode),
      if (update && visite.serverId != null)
        MapEntry('formulaire[id]', '${visite.serverId}'),
      MapEntry('formulaire[dateDebut]', _ymd(h.dateDebut)),
      MapEntry('formulaire[dateFin]', _ymd(h.dateFin)),
      MapEntry('formulaire[dureeVisite]', h.dureeVisite ?? ''),
      MapEntry(
        'formulaire[latitude]',
        SurfaceCalculator.normalizeNumber(h.latitude ?? ''),
      ),
      MapEntry(
        'formulaire[longitude]',
        SurfaceCalculator.normalizeNumber(h.longitude ?? ''),
      ),
      if (update)
        MapEntry(
          'formulaire[distance]',
          SurfaceCalculator.normalizeNumber(h.distance ?? ''),
        ),
      MapEntry('formulaire[coordinatesRecontrees]', h.contraintesRencontrees),
      MapEntry('formulaire[autre_perspectif]', h.autrePerspectif),
      MapEntry('formulaire[commentaire_1]', h.commentaire1),
      MapEntry('formulaire[commentaire_2]', h.commentaire2),
      MapEntry('formulaire[ref_lettre_commande]', h.refLettreCommande),
      MapEntry(
        'formulaire[autre_recueil_infomations]',
        h.autreRecueilInformations,
      ),
      MapEntry('formulaire[autre_observation]', h.autreObservation),
      if (update && visite.photo1.changed)
        const MapEntry('formulaire[updated1]', '1'),
      if (update && visite.photo2.changed)
        const MapEntry('formulaire[updated2]', '1'),
    ];

    for (var i = 0; i < visite.presences.length; i++) {
      final p = visite.presences[i];
      fields.addAll([
        MapEntry('presences[$i][nomPrenom]', p.nomPrenom),
        MapEntry('presences[$i][organisme]', p.organisme),
        MapEntry('presences[$i][fonction]', p.fonction),
        MapEntry('presences[$i][coordonnees]', p.coordonnees),
        MapEntry('presences[$i][email]', p.email),
        MapEntry('presences[$i][tel]', p.tel),
      ]);
    }

    for (var i = 0; i < visite.blocs.length; i++) {
      final b = visite.blocs[i];
      fields.addAll([
        MapEntry('blocs[$i][designation]', b.designation),
        MapEntry(
          'blocs[$i][niveauBloc]',
          SurfaceCalculator.normalizeNumber(b.niveauBloc),
        ),
        MapEntry(
          'blocs[$i][nombreBloc]',
          SurfaceCalculator.normalizeNumber(b.nombreBloc),
        ),
        MapEntry(
          'blocs[$i][emprise]',
          SurfaceCalculator.normalizeNumber(b.emprise),
        ),
        MapEntry('blocs[$i][typologie]', b.typologie),
        MapEntry('blocs[$i][typeBloc]', b.typeBloc),
        MapEntry(
          'blocs[$i][typeAutreOuvrage]',
          b.typeBloc == BlocTypes.batiment ? '' : (b.typeAutreOuvrage ?? ''),
        ),
      ]);
    }

    final rows = VisiteFactory.normalizeChecklist(visite.checklist);
    for (var i = 0; i < rows.length; i++) {
      final a = rows[i];
      fields.addAll([
        MapEntry('checkList[$i][appreciation]', a.appreciation ?? ''),
        MapEntry(
          'checkList[$i][recueil_informations]',
          a.recueilInformations ?? '',
        ),
        MapEntry('checkList[$i][recommendations]', a.recommendations ?? ''),
        MapEntry('checkList[$i][observations]', a.observations ?? ''),
        MapEntry('checkList[$i][element_concerne]', a.elementConcerne ?? ''),
        MapEntry('checkList[$i][ref_localisation]', a.refLocalisation ?? ''),
      ]);
    }
    return fields;
  }

  /// Photos to upload (`formulaire[photo_1|photo_2]`). On update a photo is
  /// only sent when it changed (the server keeps the previous file
  /// otherwise).
  static Map<String, String> photoFiles(
    VisiteDraft visite, {
    required bool update,
  }) =>
      {
        if (visite.photo1.localPath != null &&
            (!update || visite.photo1.changed))
          'formulaire[photo_1]': visite.photo1.localPath!,
        if (visite.photo2.localPath != null &&
            (!update || visite.photo2.changed))
          'formulaire[photo_2]': visite.photo2.localPath!,
      };

  // ---------------------------------------------------------------- helpers

  static String _ymd(DateTime? date) => date == null
      ? ''
      : '${date.year.toString().padLeft(4, '0')}-'
          '${date.month.toString().padLeft(2, '0')}-'
          '${date.day.toString().padLeft(2, '0')}';

  /// `Y-m-d` (FormulaireResource) or `d/m/Y` (VisitePreliminaireResource).
  static DateTime? _date(Object? value) {
    final text = _text(value);
    if (text == null) return null;
    final iso = DateTime.tryParse(text);
    if (iso != null) return DateTime(iso.year, iso.month, iso.day);
    final parts = text.split('/');
    if (parts.length == 3) {
      final d = int.tryParse(parts[0]);
      final m = int.tryParse(parts[1]);
      final y = int.tryParse(parts[2].split(' ').first);
      if (d != null && m != null && y != null) return DateTime(y, m, d);
    }
    return null;
  }

  static Map<String, dynamic>? _map(Object? value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return Map<String, dynamic>.from(value);
    return null;
  }

  static List<Map<String, dynamic>> _list(Object? value) => [
        if (value is List)
          for (final item in value)
            if (item is Map<String, dynamic>) item,
      ];

  static int? _int(Object? value) =>
      value is int ? value : int.tryParse('${value ?? ''}');

  static String? _text(Object? value) {
    if (value == null) return null;
    final text = '$value'.trim();
    return text.isEmpty ? null : text;
  }
}
