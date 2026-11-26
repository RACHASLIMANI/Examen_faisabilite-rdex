import 'package:flutter_test/flutter_test.dart';
import 'package:visite_pre_rdex/src/features/visites/data/remote/visite_mapper.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/entities/visite.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/rules/visite_factory.dart';

import 'visite_rules_test.dart' show completeDraft;

/// Shapes copied from the backend resources (VisitePreliminaireResource,
/// FormulaireResource, OuvrageBlocResource, PresenceResource,
/// CheckListFormulaireResource).
Map<String, dynamic> summaryJson({
  int id = 42,
  int numero = 1,
  Object? engineer = 'En cours',
  Object? director = 0,
}) =>
    {
      'id': id,
      'encrypt_id': 'eyJpdiI6IkFC/+==',
      'code_affaire': '0101.2026.0042',
      'code_site': '0001',
      'numeroVisite': numero,
      'date_creation': '02/11/2026 10:00:00',
      'date_debutV_reel': '02/11/2026',
      'date_finV_reel': '',
      'validation_ingénieur': engineer,
      'validation_directeur': director,
      'structure': {'code_ag': '01', 'nom_ag': 'CDE ALGER'},
      'affaire': {
        'codeAffaire': '0101.2026.0042',
        'intituleAffaire': 'Groupe scolaire',
        'maitreOuvrage': 'APC',
      },
      'recevabilite_affaire': 'En attente',
    };

void main() {
  group('reading', () {
    test('list row and status derivation', () {
      final s = VisiteMapper.summary(summaryJson());
      expect(s.id, 42);
      expect(s.encryptId, 'eyJpdiI6IkFC/+==');
      expect(s.affaireTitle, 'Groupe scolaire');
      expect(s.clientName, 'APC');
      expect(s.structureName, 'CDE ALGER');
      expect(s.status, VisiteStatus.brouillon);
      expect(
        VisiteMapper.summary(summaryJson(engineer: 'Validée')).status,
        VisiteStatus.aValider,
      );
      expect(
        VisiteMapper.summary(
          summaryJson(engineer: 'Validée', director: 'Validée'),
        ).status,
        VisiteStatus.approuvee,
      );
      expect(
        VisiteMapper.summary(summaryJson(director: 'Rejetée')).status,
        VisiteStatus.rejetee,
      );
    });

    test('Laravel paginated collection', () {
      final page = VisiteMapper.page({
        'data': [summaryJson(), summaryJson(id: 43)],
        'meta': {'current_page': 1, 'last_page': 3, 'total': 45},
      });
      expect(page.items, hasLength(2));
      expect(page.lastPage, 3);
      expect(page.total, 45);
    });

    test('edit payload becomes a synced draft with 21 rows', () {
      final draft = VisiteMapper.fromEdit(
        localId: 'l1',
        now: DateTime(2026, 11, 2),
        context: const VisiteContext(affaireCode: 'A', siteCode: 'S'),
        data: {
          'formulaire': {
            'id': 7,
            'encrypt_id': 'enc7',
            'dateDebut': '2026-11-02',
            'dateFin': '2026-11-03',
            'dureeVisite': '02:30',
            'latitude': '36.7',
            'longitude': '3.1',
            'distance': '12',
            'coordinatesRecontrees': 'Accès difficile',
            'autre_recueil_infomations': 'AR',
            'validation_ingénieur': 1,
            'validation_directeur': '',
            'previewUrl': 'http://h/documents/visite_photos/p1.jpg',
            'previewUrl1': null,
            'numeroVisite': 2,
          },
          'blocs': [
            {
              'designation': 'Bloc A',
              'emprise': '250',
              'niveauBloc': '3',
              'nombreBloc': '1',
              'typologie': 'Béton Armé',
              'typeBloc': 'Bâtiment',
              'typeAutreOuvrage': null,
            },
          ],
          'presences': [
            {
              'nomPrenom': 'N',
              'organisme': 'O',
              'fonction': 'F',
              'coordonnees': 'C',
              'email': null,
              'tel': '055',
            },
          ],
          'checkList': [
            {'appreciation': '1', 'observations': 'Néant'},
          ],
          'checkListDirecteur': <Object>[],
        },
      );
      expect(draft.serverId, 7);
      expect(draft.encryptId, 'enc7');
      expect(draft.numeroVisite, 2);
      expect(draft.status, VisiteStatus.aValider);
      expect(draft.syncState, VisiteSyncState.synced);
      expect(draft.header.dateFin, DateTime(2026, 11, 3));
      expect(draft.header.contraintesRencontrees, 'Accès difficile');
      expect(draft.header.contraintesRencontreesOuiNon, '1');
      expect(draft.header.autreRecueilInformations, 'AR');
      expect(draft.photo1.remoteUrl, endsWith('p1.jpg'));
      expect(draft.photo2.isEmpty, isTrue);
      expect(draft.presences.single.tel, '055');
      expect(draft.checklist, hasLength(21));
      expect(draft.checklist.first.appreciation, '1');
    });

    test('prefill reads the BRD ouvrage and blocs', () {
      final p = VisiteMapper.prefill({
        'demande': '',
        'ouvrage': {'id': 128, 'intitule': 'Op', 'distance_site_cde': 12},
        'client': {'nomPrenom': 'Client SPA'},
        'blocs': [
          {
            'designation': 'B1',
            'typeBloc': 'Autre',
            'typeAutreOuvrage': 'En Réseau'
          },
        ],
        'localisation': '',
      });
      expect(p.refBrd, '128');
      expect(p.operationTitle, 'Op');
      expect(p.distance, '12');
      expect(p.clientName, 'Client SPA');
      expect(p.blocs.single.typeBloc, BlocTypes.autreOuvrage);
      expect(p.blocs.single.typeAutreOuvrage, BlocTypes.reseau);
    });

    test('prefill reads GPS from localisation (longetude key)', () {
      final p = VisiteMapper.prefill({
        'demande': {'intitule_affaire': 'ffaire tets alger'},
        'ouvrage': {
          'id': 5031,
          'intitule': 'LNGOGIPRIRT',
          'distance_site_cde': '10.00',
          'localisation': {
            'adresse': 'BECHAR',
            'latitude': '36.7912902',
            'longetude': '3.2926194',
          },
        },
        'client': {'nomPrenom': 'Yacina'},
        'blocs': <Object>[],
        'localisation': {
          'adresse': 'BECHAR',
          'latitude': '36.7912902',
          'longetude': '3.2926194',
        },
      });
      expect(p.latitude, '36.7912902');
      expect(p.longitude, '3.2926194');
      expect(p.localisation, 'BECHAR');
    });

    test('missing ouvrage ("" in the backend answer) is tolerated', () {
      final p = VisiteMapper.prefill({
        'ouvrage': '',
        'client': <String, dynamic>{},
        'blocs': <Object>[],
      });
      expect(p.refBrd, isNull);
      expect(p.blocs, isEmpty);
    });
  });

  group('writing (store/update multipart)', () {
    Map<String, String> asMap(List<MapEntry<String, String>> f) =>
        {for (final e in f) e.key: e.value};

    test('exact backend keys, normalized numbers, Y-m-d dates', () {
      final d = completeDraft().copyWith(
        header: completeDraft().header.copyWith(
              latitude: '36,7',
              distance: '12,5',
              refLettreCommande: 'LC-1',
            ),
        blocs: const [
          VisiteBloc(
            designation: 'B',
            emprise: '12,5',
            niveauBloc: '3',
            nombreBloc: '1',
            typologie: 'Béton Armé',
          ),
        ],
      );
      final f = asMap(VisiteMapper.fields(d, update: false));
      expect(f['affaire'], 'A');
      expect(f['site'], 'S');
      expect(f['formulaire[dateDebut]'], '2026-11-02');
      expect(f['formulaire[dureeVisite]'], '01:30');
      expect(f['formulaire[latitude]'], '36.7');
      expect(f['formulaire[ref_lettre_commande]'], 'LC-1');
      expect(f.containsKey('formulaire[coordinatesRecontrees]'), isTrue);
      expect(f.containsKey('formulaire[autre_recueil_infomations]'), isTrue);
      expect(f['blocs[0][emprise]'], '12.5');
      expect(f['blocs[0][typeBloc]'], 'Bâtiment');
      expect(f['blocs[0][typeAutreOuvrage]'], '');
      expect(f['presences[0][coordonnees]'], 'C');
      // Store: no id, no distance (the backend takes it from the BRD).
      expect(f.containsKey('formulaire[id]'), isFalse);
      expect(f.containsKey('formulaire[distance]'), isFalse);
    });

    test('every one of the 21 checklist rows sends all 6 keys', () {
      final d =
          completeDraft().copyWith(checklist: VisiteFactory.emptyChecklist());
      final keys = VisiteMapper.fields(d, update: false)
          .map((e) => e.key)
          .where((k) => k.startsWith('checkList['))
          .toList();
      expect(keys, hasLength(21 * 6));
      expect(keys, contains('checkList[20][ref_localisation]'));
      // Unanswered → '' (ConvertEmptyStringsToNull makes it null server side).
      final f = asMap(VisiteMapper.fields(d, update: false));
      expect(f['checkList[0][appreciation]'], '');
      expect(f['checkList[6][appreciation]'], '0');
    });

    test('update sends the plain id, the distance and photo flags', () {
      final d = completeDraft().copyWith(
        serverId: 7,
        encryptId: 'enc',
        photo1: const VisitePhoto(localPath: '/p1.jpg', changed: true),
        photo2: const VisitePhoto(remoteUrl: 'http://h/p2.jpg'),
      );
      final f = asMap(VisiteMapper.fields(d, update: true));
      expect(f['formulaire[id]'], '7');
      expect(f.containsKey('formulaire[distance]'), isTrue);
      expect(f['formulaire[updated1]'], '1');
      expect(f.containsKey('formulaire[updated2]'), isFalse);
      expect(
        VisiteMapper.photoFiles(d, update: true),
        {'formulaire[photo_1]': '/p1.jpg'},
      );
    });
  });
}
