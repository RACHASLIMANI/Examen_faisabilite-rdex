import 'dart:async';

import 'package:injectable/injectable.dart';

import '../../../../core/demo/demo.dart';
import '../../../../core/di/environments.dart';
import '../../domain/entities/fiche.dart';
import '../../domain/repositories/fiches_repository.dart';
import 'demo_form_schema.dart';

/// DEMO ONLY — in-memory fiches (lost on restart). The real implementation
/// persists to Drift inside transactions.
@demo
@lazySingleton
class DemoFichesRepository implements FichesRepository {
  DemoFichesRepository() {
    for (final fiche in _seed()) {
      _fiches[fiche.localId] = fiche;
    }
  }

  final Map<String, Fiche> _fiches = {};
  final StreamController<List<Fiche>> _changes =
      StreamController<List<Fiche>>.broadcast();
  int _sequence = 7;

  List<Fiche> get _sorted => _fiches.values.toList()
    ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

  void _emit() => _changes.add(_sorted);

  @override
  Stream<List<Fiche>> watchAll() async* {
    await demoLatency();
    yield _sorted;
    yield* _changes.stream;
  }

  @override
  Future<Fiche?> findById(String localId) async {
    await demoLatency(150);
    return _fiches[localId];
  }

  @override
  Future<Fiche> createDraft({
    required String schemaId,
    required String authorName,
    FicheContext? context,
    EmergencyInfo? emergency,
  }) async {
    await demoLatency(250);
    final now = DateTime.now();
    final fiche = Fiche(
      localId: demoId(),
      reference: _nextReference(emergency != null),
      schemaId: schemaId,
      context: context,
      emergency: emergency,
      status: FicheStatus.draft,
      syncState: FicheSyncState.localOnly,
      createdAt: now,
      updatedAt: now,
      authorName: authorName,
    );
    _fiches[fiche.localId] = fiche;
    _emit();
    return fiche;
  }

  @override
  Future<void> saveDraft(String localId, Map<String, Object?> values) async {
    await demoLatency(120);
    final fiche = _fiches[localId];
    if (fiche == null || !fiche.isEditable) return;
    _fiches[localId] = fiche.copyWith(
      values: Map.unmodifiable(values),
      updatedAt: DateTime.now(),
    );
    _emit();
  }

  @override
  Future<void> validate(String localId) async {
    await demoLatency(300);
    final fiche = _fiches[localId];
    if (fiche == null) return;
    _fiches[localId] = fiche.copyWith(
      status: FicheStatus.validated,
      syncState: FicheSyncState.pending,
      updatedAt: DateTime.now(),
    );
    _emit();
  }

  /// Used by the demo synchronization only.
  void setSyncState(String localId, FicheSyncState state, {String? error}) {
    final fiche = _fiches[localId];
    if (fiche == null) return;
    // Freezed copyWith: passing null explicitly clears the previous error.
    _fiches[localId] = fiche.copyWith(syncState: state, syncError: error);
    _emit();
  }

  List<Fiche> get snapshot => _sorted;

  String _nextReference(bool emergency) {
    _sequence++;
    final n = _sequence.toString().padLeft(4, '0');
    return emergency ? 'URG-L-$n' : 'DE-L-$n';
  }

  static List<Fiche> _seed() {
    final now = DateTime.now();
    Fiche fiche(
      int n, {
      required FicheStatus status,
      required FicheSyncState sync,
      required Duration age,
      FicheContext? context,
      EmergencyInfo? emergency,
      Map<String, Object?> values = const {},
      String? error,
    }) =>
        Fiche(
          localId: 'demo-$n',
          reference:
              '${emergency != null ? 'URG' : 'DE'}-L-${n.toString().padLeft(4, '0')}',
          schemaId: demoTestSchema.id,
          context: context,
          emergency: emergency,
          status: status,
          syncState: sync,
          syncError: error,
          createdAt: now.subtract(age + const Duration(hours: 3)),
          updatedAt: now.subtract(age),
          authorName: 'Ingénieur Démo',
          values: values,
        );

    const school = FicheContext(
      affaireCode: 'DEMO-2026-0142',
      affaireTitle: 'Groupe scolaire 12 classes',
      siteCode: '0001',
      siteAddress: 'Bloc pédagogique A — adresse fictive',
    );
    const tower = FicheContext(
      affaireCode: 'DEMO-2026-0157',
      affaireTitle: 'Immeuble R+8 — 64 logements',
      siteCode: '0000',
      siteAddress: 'Parcelle unique — adresse fictive',
    );
    const reservoir = FicheContext(
      affaireCode: 'DEMO-2025-0988',
      affaireTitle: 'Réservoir d\'eau 2 × 1000 m³',
      siteCode: '0002',
      siteAddress: 'Réservoir sud — adresse fictive',
    );
    final complete = <String, Object?>{
      'visit_date': now.subtract(const Duration(days: 2)),
      'has_defects': false,
      'photos': [
        FichePhoto(id: 'p1', createdAt: now),
        FichePhoto(id: 'p2', createdAt: now),
      ],
      'observations': 'Observation de démonstration.',
      'conclusion': 'Conclusion de démonstration.',
      'signature': SignatureData(
        strokes: const [
          [
            SignaturePoint(0.1, 0.6),
            SignaturePoint(0.3, 0.3),
            SignaturePoint(0.5, 0.7),
            SignaturePoint(0.7, 0.35),
            SignaturePoint(0.9, 0.55),
          ],
        ],
        signerName: 'Ingénieur Démo',
        signedAt: now,
      ),
    };

    return [
      fiche(
        1,
        status: FicheStatus.draft,
        sync: FicheSyncState.localOnly,
        age: const Duration(minutes: 25),
        context: school,
        values: {
          'visit_date': now,
          'has_defects': true,
          'defects_description': 'Description de démonstration.',
        },
      ),
      fiche(
        2,
        status: FicheStatus.draft,
        sync: FicheSyncState.localOnly,
        age: const Duration(hours: 5),
        emergency: const EmergencyInfo(
          locationDescription: 'Bâtiment R+2 — localisation fictive',
          reason: 'Référence de construction indisponible (démo)',
        ),
      ),
      fiche(
        3,
        status: FicheStatus.validated,
        sync: FicheSyncState.pending,
        age: const Duration(hours: 9),
        context: tower,
        values: complete,
      ),
      fiche(
        4,
        status: FicheStatus.validated,
        sync: FicheSyncState.failed,
        age: const Duration(days: 1),
        context: reservoir,
        values: complete,
        error: 'sync.error_demo_server',
      ),
      fiche(
        5,
        status: FicheStatus.validated,
        sync: FicheSyncState.synced,
        age: const Duration(days: 3),
        context: school,
        values: complete,
      ),
      fiche(
        6,
        status: FicheStatus.validated,
        sync: FicheSyncState.synced,
        age: const Duration(days: 6),
        context: tower,
        values: complete,
      ),
    ];
  }
}
