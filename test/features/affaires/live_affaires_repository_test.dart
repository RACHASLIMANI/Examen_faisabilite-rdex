import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visite_pre_rdex/src/core/config/app_environment.dart';
import 'package:visite_pre_rdex/src/core/config/flavor.dart';
import 'package:visite_pre_rdex/src/core/database/app_database.dart';
import 'package:visite_pre_rdex/src/core/network/dio_factory.dart';
import 'package:visite_pre_rdex/src/core/security/session_scope.dart';
import 'package:visite_pre_rdex/src/features/affaires/data/live/live_affaires_repository.dart';

import '../../helpers/affaire_site_privilege_fixture.dart';
import '../../helpers/fake_http.dart';

/// AffaireResource shape (only the fields the app reads).
Map<String, dynamic> _affaire(
  String code, {
  Object? charge,
  Object? assignment,
}) =>
    {
      'codeAffaire': code,
      'intituleAffaire': 'Affaire $code',
      'nomAgence': 'CDE ALGER',
      'direction': 'DDE',
      'dateCreationAffaire': '02/11/2026',
      'chargedaffaire': charge,
      'chargedaffaire_new': assignment,
      'sitesCollection': [
        {'Code_Affaire': code, 'Code_Site': '0001', 'adress_proj': 'Alger'},
      ],
    };

void main() {
  late AppDatabase db;
  late RoutedAdapter http;

  LiveAffairesRepository build(Map<String, Object> routes, String matricule) {
    http = RoutedAdapter(routes);
    final dio = createDio(
      AppEnvironment(
        flavor: Flavor.dev,
        demoMode: false,
        apiBaseUrl: Uri.parse('http://rdex.test/api/'),
      ),
      MemoryTokenStore()..token = 't',
    )..httpClientAdapter = http;
    db = AppDatabase(NativeDatabase.memory());
    final session = SessionScope()
      ..update(matricule: matricule, offline: false);
    return LiveAffairesRepository(dio, db, session);
  }

  tearDown(() => db.close());

  test('the affairs list is the one the backend returns (no app filter)',
      () async {
    final repo = build({
      'GET privilege/affaire_site': (200, affaireSitePrivilegeOk),
      'GET affaires/version2': (
        200,
        {
          'data': {
            'affaires': [
              // chargé d'affaire on the affair itself (leading zeros differ)
              _affaire('A1', charge: {'Matricule': '12345', 'Nom': 'B'}),
              // active TuserSite assignment (role 1)
              _affaire(
                'A2',
                assignment: {
                  'MatriculeSal': '012345',
                  'user': {'Matricule': '012345'},
                },
              ),
              // someone else's affair
              _affaire('A3', charge: {'Matricule': '999999'}),
              // no chargé at all
              _affaire('A4'),
            ],
            'pagination': {
              'per_page': 50,
              'page': 1,
              'lastPage': 1,
              'total': 4
            },
          },
        }
      ),
      'GET visites-dashboard': (
        200,
        {
          'data': [
            {
              'affaire': _affaire('A5', charge: {'Matricule': '012345'})
            },
            {
              'affaire': _affaire('A6', charge: {'Matricule': '777'})
            },
          ],
          'meta': {'current_page': 1, 'last_page': 1, 'total': 2},
        }
      ),
    }, '012345');

    final affaires = await repo.fetchAll();

    // Every affair of GET /api/affaires/version2, plus dashboard complements.
    expect(
      affaires.map((a) => a.code).toSet(),
      {'A1', 'A2', 'A3', 'A4', 'A5', 'A6'},
    );
    expect(
        affaires.firstWhere((a) => a.code == 'A1').sites.single.code, '0001');
    expect(http.calls.first, 'GET privilege/affaire_site');
  });

  test('a list wrapped as a resource collection is read too', () async {
    final repo = build({
      'GET privilege/affaire_site': (200, affaireSitePrivilegeOk),
      'GET affaires/version2': (
        200,
        {
          'data': {
            'affaires': {
              'data': [
                _affaire('B1', charge: {'Matricule': '012345'}),
              ],
            },
            'pagination': {'lastPage': 1, 'page': 1, 'total': 1},
          },
        }
      ),
      'GET visites-dashboard': (200, {'data': <Object>[]}),
    }, '012345');

    expect((await repo.fetchAll()).single.code, 'B1');
  });

  test('version2 pagination: every page is requested until lastPage', () async {
    final repo = build({
      'GET privilege/affaire_site': (200, affaireSitePrivilegeOk),
      'GET affaires/version2': (RequestOptions r) {
        final raw = r.queryParameters['page'] ?? 1;
        final page = raw is int ? raw : int.parse('$raw');
        return (
          200,
          {
            'data': {
              'affaires': [_affaire('P$page')],
              'pagination': {
                'per_page': 10,
                'page': page,
                'lastPage': 3,
                'total': 29,
              },
            },
          },
        );
      },
      'GET visites-dashboard': (200, {'data': <Object>[]}),
    }, '012345');

    final affaires = await repo.fetchAll();
    expect(affaires.map((a) => a.code).toSet(), {'P1', 'P2', 'P3'});
    expect(
      http.calls.where((c) => c.startsWith('GET affaires/version2')).length,
      3,
    );
  });
}
