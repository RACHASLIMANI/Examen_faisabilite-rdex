import 'dart:convert';

import 'package:visite_pre_rdex/src/features/affaires/domain/entities/affaire.dart';
import 'package:visite_pre_rdex/src/features/auth/domain/entities/engineer.dart';
import 'package:visite_pre_rdex/src/features/fiches/domain/entities/fiche.dart';
import 'package:flutter_test/flutter_test.dart';

/// JSON round trips go through a real encode/decode, as storage would.
T roundTrip<T>(
  Map<String, dynamic> Function() toJson,
  T Function(Map<String, dynamic>) fromJson,
) =>
    fromJson(jsonDecode(jsonEncode(toJson())) as Map<String, dynamic>);

void main() {
  final signedAt = DateTime.utc(2026, 10, 27, 9, 30);

  test('Engineer round trip', () {
    const engineer = Engineer(
      matricule: '012345',
      fullName: 'Nom Prénom',
      structure: 'Agence',
      role: 'Ingénieur',
    );
    expect(roundTrip(engineer.toJson, Engineer.fromJson), engineer);
  });

  test('Affaire with sites round trip (nested lists, nullable coords)', () {
    const affaire = Affaire(
      code: 'A-1',
      title: 'Titre',
      agency: 'Agence',
      region: 'DR',
      year: 2026,
      sites: [
        Site(code: '0001', affaireCode: 'A-1', address: 'x', latitude: 36.7),
        Site(code: '0002', affaireCode: 'A-1', address: 'y'),
      ],
    );
    final back = roundTrip(affaire.toJson, Affaire.fromJson);
    expect(back, affaire);
    expect(back.sites[1].latitude, isNull);
    expect(back.isMultiSite, isTrue);
  });

  test('SignatureData round trip keeps every stroke point', () {
    final signature = SignatureData(
      strokes: const [
        [SignaturePoint(0.1, 0.2), SignaturePoint(0.3, 0.4)],
        [SignaturePoint(0.5, 0.6)],
      ],
      signerName: 'Nom',
      signedAt: signedAt,
    );
    expect(roundTrip(signature.toJson, SignatureData.fromJson), signature);
  });

  test('FichePhoto default caption and round trip', () {
    final photo = FichePhoto(id: 'p1', createdAt: signedAt);
    expect(photo.caption, '');
    expect(roundTrip(photo.toJson, FichePhoto.fromJson), photo);
  });

  test('EmergencyInfo / FicheContext round trip', () {
    const emergency = EmergencyInfo(
      locationDescription: 'Lieu',
      reason: 'Motif',
      latitude: 36.7,
      longitude: 3.05,
    );
    const context = FicheContext(
      affaireCode: 'A-1',
      affaireTitle: 'Titre',
      siteCode: '0000',
      siteAddress: 'Adresse',
    );
    expect(roundTrip(emergency.toJson, EmergencyInfo.fromJson), emergency);
    expect(roundTrip(context.toJson, FicheContext.fromJson), context);
  });

  test('missing required key fails loudly (checked mode)', () {
    expect(
      () => Engineer.fromJson({'matricule': '1', 'fullName': 'x'}),
      throwsA(anything),
    );
  });

  test('Fiche has value equality and copyWith can clear a field', () {
    final fiche = Fiche(
      localId: 'l1',
      reference: 'DE-L-0001',
      schemaId: 's',
      status: FicheStatus.validated,
      syncState: FicheSyncState.failed,
      createdAt: signedAt,
      updatedAt: signedAt,
      authorName: 'Nom',
      syncError: 'sync.error_offline',
    );
    final copy = fiche.copyWith();
    expect(copy, fiche);
    final cleared = fiche.copyWith(
      syncState: FicheSyncState.pending,
      syncError: null,
    );
    expect(cleared.syncError, isNull);
    expect(cleared.isEditable, isFalse);
  });
}
