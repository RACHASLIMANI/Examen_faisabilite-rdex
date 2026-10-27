import 'package:injectable/injectable.dart';

import '../../../../core/demo/demo.dart';
import '../../../../core/di/environments.dart';
import '../../domain/entities/affaire.dart';
import '../../domain/repositories/affaires_repository.dart';

/// DEMO ONLY — fictitious affairs for design review. Codes are prefixed with
/// `DEMO-` so they can never be mistaken for real dossiers.
@demo
@LazySingleton(as: AffairesRepository)
class DemoAffairesRepository implements AffairesRepository {
  static final List<Affaire> _affaires = [
    _affaire('DEMO-2026-0142', 'Groupe scolaire 12 classes', 'Agence Est', 3, [
      'Bloc pédagogique A',
      'Bloc administratif',
      'Cantine et préau',
    ]),
    _affaire(
        'DEMO-2026-0157', 'Immeuble R+8 — 64 logements', 'Agence Centre', 1, [
      'Parcelle unique',
    ]),
    _affaire(
        'DEMO-2026-0163', 'Centre de santé de proximité', 'Agence Ouest', 1, [
      'Parcelle unique',
    ]),
    _affaire(
        'DEMO-2025-0988', 'Réservoir d\'eau 2 × 1000 m³', 'Agence Sud', 2, [
      'Réservoir nord',
      'Réservoir sud',
    ]),
    _affaire(
        'DEMO-2025-0921', 'Siège administratif communal', 'Agence Centre', 1, [
      'Parcelle unique',
    ]),
    _affaire('DEMO-2025-0874', 'Halle de marché couvert', 'Agence Est', 1, [
      'Parcelle unique',
    ]),
  ];

  static Affaire _affaire(
    String code,
    String title,
    String agency,
    int siteCount,
    List<String> siteNames,
  ) {
    return Affaire(
      code: code,
      title: title,
      agency: agency,
      region: 'Direction régionale (démo)',
      year: int.parse(code.substring(5, 9)),
      sites: [
        for (var i = 0; i < siteNames.length; i++)
          Site(
            code: siteCount == 1 ? '0000' : (i + 1).toString().padLeft(4, '0'),
            affaireCode: code,
            address: '${siteNames[i]} — adresse fictive',
            latitude: 36.70 + i * 0.01,
            longitude: 3.05 + i * 0.01,
          ),
      ],
    );
  }

  @override
  Future<List<Affaire>> fetchAll() async {
    await demoLatency();
    return _affaires;
  }

  @override
  Future<Affaire?> findByCode(String code) async {
    await demoLatency(150);
    for (final affaire in _affaires) {
      if (affaire.code == code) return affaire;
    }
    return null;
  }
}
