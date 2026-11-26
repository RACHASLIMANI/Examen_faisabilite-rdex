import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:visite_pre_rdex/src/core/network/json_map.dart';
import 'package:visite_pre_rdex/src/features/affaires/data/live/live_affaires_repository.dart';

void main() {
  test('jsonMapRows reads paginated Laravel resource collections', () {
    final body = jsonDecode('''
      {
        "affaires": {
          "data": [
            {"codeAffaire": "A1", "intituleAffaire": "Test", "nomAgence": "CDE"}
          ]
        }
      }
    ''') as Map<String, dynamic>;

    final rows = jsonMapRows(body['affaires']);
    expect(rows, hasLength(1));
    expect(AffaireDto.toAffaire(rows.first).code, 'A1');
  });

  test('version2 affaires array (direct list) is parsed', () {
    final body = jsonDecode('''
      {
        "affaires": [
          {
            "codeAffaire": "2026160003",
            "intituleAffaire": "testa lger",
            "nomAgence": "CDE ALGER",
            "direction": "DDE",
            "dateCreationAffaire": "12/02/2026",
            "sitesCollection": [
              {"Code_Site": "0000", "Code_Affaire": "2026160003", "adress_proj": "alger", "Wilaya": "Alger", "Commune": "BOUZAREAH"}
            ]
          }
        ]
      }
    ''') as Map<String, dynamic>;

    final rows = jsonMapRows(body['affaires']);
    expect(rows.single['codeAffaire'], '2026160003');
    expect(AffaireDto.toAffaire(rows.first).sites.single.code, '0000');
  });

  test('AffaireDto accepts legacy PascalCase keys', () {
    final a = AffaireDto.toAffaire({
      'Code_Affaire': '0101.2026.0042',
      'IntituleAffaire': 'Ecole',
      'nom_agence': 'CDE ALGER',
      'Nom_DR': 'DDE',
      'annee': '2026',
    });
    expect(a.code, '0101.2026.0042');
    expect(a.title, 'Ecole');
    expect(a.year, 2026);
  });
}
