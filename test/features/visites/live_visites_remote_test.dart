import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visite_pre_rdex/src/core/config/app_environment.dart';
import 'package:visite_pre_rdex/src/core/config/flavor.dart';
import 'package:visite_pre_rdex/src/core/network/dio_factory.dart';
import 'package:visite_pre_rdex/src/core/security/session_scope.dart';
import 'package:visite_pre_rdex/src/features/visites/data/local/visite_local_store.dart';
import 'package:visite_pre_rdex/src/features/visites/data/remote/live_visites_remote.dart';
import 'package:visite_pre_rdex/src/features/visites/data/remote/visites_api.dart';
import 'package:visite_pre_rdex/src/features/visites/data/visites_repository_impl.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/entities/visite.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/repositories/visites_repository.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/rules/engineer_completeness.dart';

import '../../helpers/fake_http.dart';
import 'visite_mapper_test.dart' show summaryJson;
import 'visite_rules_test.dart' show completeDraft;

/// Live remote + repository against a scripted RDEX server: the exact
/// request sequences of a send, including the backend workarounds.
void main() {
  late RoutedAdapter http;
  late LiveVisitesRemote remote;
  late VisitesRepositoryImpl repo;

  void build(Map<String, Object> routes) {
    http = RoutedAdapter(routes);
    final tokens = MemoryTokenStore()..token = '1|abc';
    final dio = createDio(
      AppEnvironment(
        flavor: Flavor.dev,
        demoMode: false,
        apiBaseUrl: Uri.parse('http://rdex.test/api/'),
      ),
      tokens,
    )..httpClientAdapter = http;
    remote = LiveVisitesRemote(VisitesApi(dio));
    repo =
        VisitesRepositoryImpl(MemoryVisiteLocalStore(), remote, SessionScope());
  }

  Map<String, dynamic> row(int id, int numero) => {
        ...summaryJson(id: id, numero: numero),
        'code_affaire': '0101',
        'code_site': '0001',
        'encrypt_id': 'enc$id',
      };

  Map<String, Object?> listOf(List<Map<String, dynamic>> rows) => {
        'message': 'success',
        'data': {'visites': rows, 'avisCentral': null},
      };

  FakeAnswer exists(bool exists, [String? avis]) => (
        200,
        {
          'data': {'exists': exists, 'avisCentrel': avis},
        }
      );

  /// A local draft ready to send, with a photo on "disk".
  Future<String> draftId({String? photo}) async {
    await repo.useAccount('012345');
    final d = await repo.createDraft(
      context: const VisiteContext(affaireCode: '0101', siteCode: '0001'),
      numeroVisite: 1,
    );
    final c = completeDraft();
    await repo.saveLocal(
      d.copyWith(
        header: c.header.copyWith(distance: '12'),
        blocs: c.blocs,
        presences: [c.presences.single.copyWith(email: 'a@b.dz', tel: '055')],
        checklist: c.checklist,
        photo1: photo == null
            ? const VisitePhoto()
            : VisitePhoto(localPath: photo, changed: true),
      ),
    );
    return d.localId;
  }

  test(
      'first visit: plan → store (header + checklist) → find created → '
      'full update (distance, attendee email/tel)', () async {
    var rows = <Map<String, dynamic>>[];
    build({
      'GET visite-preliminaire-exists': exists(false),
      'GET visites-preliminaires': (RequestOptions r) => (200, listOf(rows)),
      'POST visite-preliminaire/store': (RequestOptions r) {
        rows = [row(9, 1)];
        return (
          200,
          {
            'data': {'visiteId': 9}
          }
        );
      },
      'POST visite-preliminaire/update/enc9': (200, {'data': <Object>[]}),
    });

    final sent = await repo.send(await draftId());

    expect(http.calls, [
      'GET visite-preliminaire-exists',
      'GET visites-preliminaires',
      'POST visite-preliminaire/store',
      'GET visites-preliminaires',
      'POST visite-preliminaire/update/enc9',
    ]);
    final store = formFields(http.requests[2]);
    expect(store.keys.where((k) => k.startsWith('presences')), isEmpty);
    expect(store['checkList[20][recommendations]'], 'reco');
    final update = formFields(http.requests.last);
    expect(update['formulaire[id]'], '9');
    expect(update['formulaire[distance]'], '12');
    expect(update['presences[0][email]'], 'a@b.dz');
    expect(update['presences[0][tel]'], '055');
    expect(http.requests[2].headers['Authorization'], 'Bearer 1|abc');
    expect(sent.serverId, 9);
    expect(sent.encryptId, 'enc9');
    expect(sent.syncState, VisiteSyncState.synced);
    expect(sent.createKnownIds, isNull);
  });

  test('refused when a report exists and the opinion is not unfavourable',
      () async {
    build({'GET visite-preliminaire-exists': exists(true, 'Favorable')});
    final id = await draftId();
    await expectLater(
      repo.send(id),
      throwsA(
        isA<VisiteException>().having(
          (e) => e.messageKey,
          'key',
          'visites.error_already_exists',
        ),
      ),
    );
    expect(http.calls, ['GET visite-preliminaire-exists'], reason: 'no store');
    expect((await repo.findLocal(id))!.syncState, VisiteSyncState.failed);
  });

  test(
      'new version: the backend returns the FIRST visit id, the created '
      'record is recognised by its new id and completed by update', () async {
    var rows = [row(3, 1)];
    build({
      'GET visite-preliminaire-exists': exists(true, 'Défavorable'),
      'GET visites-preliminaires': (RequestOptions r) => (200, listOf(rows)),
      'POST visite-preliminaire/store': (RequestOptions r) {
        rows = [row(8, 2), ...rows];
        return (
          200,
          {
            'data': {'visiteId': 3}
          }
        );
      },
      'POST visite-preliminaire/update/enc8': (200, {'data': <Object>[]}),
    });

    final sent = await repo.send(await draftId());

    expect(sent.serverId, 8);
    expect(sent.numeroVisite, 2);
    expect(http.calls.last, 'POST visite-preliminaire/update/enc8');
    expect(formFields(http.requests.last)['presences[0][nomPrenom]'], 'N');
    expect(http.calls, isNot(contains('POST visite-preliminaire/update/enc3')));
  });

  test(
      'store committed but its response lost: the retry adopts the record, '
      'no second store', () async {
    var rows = <Map<String, dynamic>>[];
    var storeCalls = 0;
    build({
      'GET visite-preliminaire-exists': exists(false),
      'GET visites-preliminaires': (RequestOptions r) => (200, listOf(rows)),
      'POST visite-preliminaire/store': (RequestOptions r) {
        storeCalls++;
        rows = [row(9, 1)];
        return (503, {'message': 'gateway timeout'}); // committed, answer lost
      },
      'POST visite-preliminaire/update/enc9': (200, {'data': <Object>[]}),
    });
    final id = await draftId();

    await expectLater(repo.send(id), throwsA(isA<VisiteException>()));
    final failed = (await repo.findLocal(id))!;
    expect(failed.syncState, VisiteSyncState.failed);
    expect(failed.createKnownIds, isEmpty, reason: 'plan persisted');

    final sent = await repo.send(id);
    expect(storeCalls, 1);
    expect(sent.serverId, 9);
    expect(sent.syncState, VisiteSyncState.synced);
  });

  test(
      'another engineer creates a version at the same time: ambiguous, '
      'nobody else\'s record is updated', () async {
    var rows = [row(3, 1)];
    build({
      'GET visite-preliminaire-exists': exists(true, 'Défavorable'),
      'GET visites-preliminaires': (RequestOptions r) => (200, listOf(rows)),
      'POST visite-preliminaire/store': (RequestOptions r) {
        rows = [row(11, 3), row(10, 2), ...rows];
        return (
          200,
          {
            'data': {'visiteId': 3}
          }
        );
      },
    });
    final id = await draftId();

    await expectLater(
      repo.send(id),
      throwsA(
        isA<VisiteException>().having(
          (e) => e.messageKey,
          'key',
          'visites.error_create_ambiguous',
        ),
      ),
    );
    expect(http.calls.where((c) => c.contains('/update/')), isEmpty);
    expect((await repo.findLocal(id))!.serverId, isNull);
  });

  test('a missing photo file fails the send (not stuck in uploading)',
      () async {
    var rows = <Map<String, dynamic>>[];
    build({
      'GET visite-preliminaire-exists': exists(false),
      'GET visites-preliminaires': (RequestOptions r) => (200, listOf(rows)),
      'POST visite-preliminaire/store': (RequestOptions r) {
        rows = [row(9, 1)];
        return (
          200,
          {
            'data': {'visiteId': 9}
          }
        );
      },
    });
    final id = await draftId(photo: '/nowhere/photo.jpg');

    await expectLater(
      repo.send(id),
      throwsA(
        isA<VisiteException>().having(
          (e) => e.messageKey,
          'key',
          'visites.error_photo_missing',
        ),
      ),
    );
    final kept = (await repo.findLocal(id))!;
    expect(kept.syncState, VisiteSyncState.failed);
    expect(kept.serverId, 9, reason: 'created record kept: retry = update');
    expect(kept.hasUnsentChanges, isTrue);
  });

  test('engineer validation: check true / step reported', () async {
    build({
      'POST visite-preliminaire-validation/valider-ingenieur/ok': (
        200,
        {
          'data': {'check': true}
        }
      ),
      'POST visite-preliminaire-validation/valider-ingenieur/ko': (
        200,
        {
          'data': {'step': 6, 'check': false}
        }
      ),
    });
    expect(await remote.validateEngineer('ok'), isNull);
    expect(await remote.validateEngineer('ko'), CompletenessStep.dangers);
  });

  test('encrypted ids are URL-encoded in the path', () async {
    build({});
    try {
      await remote.delete('ab/c+d=');
    } on Object {
      // 404 from the fake: only the request path matters here.
    }
    expect(
      http.requests.single.uri.path,
      '/api/visite-preliminaire/ab%2Fc%2Bd%3D',
    );
  });

  test('the API token is never sent to another host (photo URLs)', () async {
    build({});
    final dio = createDio(
      AppEnvironment(
        flavor: Flavor.dev,
        demoMode: false,
        apiBaseUrl: Uri.parse('http://rdex.test/api/'),
      ),
      MemoryTokenStore()..token = 'secret',
    )..httpClientAdapter = http;
    try {
      await dio.get<void>('http://cdn.other.test/p.jpg');
    } on Object {
      // 404 from the fake.
    }
    expect(http.requests.last.headers.containsKey('Authorization'), isFalse);
  });

  test('dashboard query parameters', () async {
    build({
      'GET visites-dashboard': (
        200,
        {
          'data': [summaryJson()],
          'meta': {'current_page': 1, 'last_page': 1, 'total': 1},
        }
      ),
    });
    final page = await remote.fetchPage(
      page: 1,
      search: ' 0101 ',
      filter: VisiteFilter.aValider,
    );
    expect(page.items.single.id, 42);
    expect(http.requests.single.queryParameters, {
      'page': 1,
      'per_page': 20,
      'sort_by': 'id',
      'order': 'desc',
      'filter': '0101',
      'filter_by_etat': 'valide',
    });
  });
}
