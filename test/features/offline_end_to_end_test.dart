import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:visite_pre_rdex/src/core/config/app_environment.dart';
import 'package:visite_pre_rdex/src/core/config/flavor.dart';
import 'package:visite_pre_rdex/src/core/database/app_database.dart';
import 'package:visite_pre_rdex/src/core/network/dio_factory.dart';
import 'package:visite_pre_rdex/src/core/security/session_scope.dart';
import 'package:visite_pre_rdex/src/features/auth/data/live/live_auth_repository.dart';
import 'package:visite_pre_rdex/src/features/auth/data/local/offline_accounts.dart';
import 'package:visite_pre_rdex/src/features/synchronization/data/sync_engine.dart';
import 'package:visite_pre_rdex/src/features/visites/data/local/visite_local_store.dart';
import 'package:visite_pre_rdex/src/features/visites/data/pdf/visite_pdf_builder.dart';
import 'package:visite_pre_rdex/src/features/visites/data/visites_repository_impl.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/entities/visite.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/repositories/visites_repository.dart';

import '../helpers/affaire_site_privilege_fixture.dart';
import '../helpers/fake_http.dart';
import '../helpers/fake_visites_server.dart';
import 'visites/visite_rules_test.dart' show completeDraft;

/// Keystore that survives "restarts" (like the platform keystore).
class _Keystore extends Fake implements FlutterSecureStorage {
  final Map<String, String> values = {};

  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async =>
      values[key];

  @override
  Future<void> write({
    required String key,
    required String? value,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async =>
      value == null ? values.remove(key) : values[key] = value;

  @override
  Future<void> delete({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async =>
      values.remove(key);
}

class _Dir implements VisitesDirectory {
  _Dir(this.dir);

  final Directory dir;

  @override
  Future<Directory> resolve() async => dir;
}

/// The app as rebuilt at each launch, on the same files (SQLite database,
/// photo folder, keystore).
class _App {
  _App(File dbFile, Directory docs, this.keystore, this.http, this.server)
      : db = AppDatabase(NativeDatabase(dbFile)) {
    session = SessionScope();
    final dio = createDio(
      AppEnvironment(
        flavor: Flavor.dev,
        demoMode: false,
        apiBaseUrl: Uri.parse('http://rdex.test/api/'),
      ),
      tokens,
    )..httpClientAdapter = http;
    auth = LiveAuthRepository(
      dio,
      tokens,
      keystore,
      OfflineAccounts(db, keystore)..iterations = 1000,
    );
    visites = VisitesRepositoryImpl(
      DriftVisiteLocalStore(db, _Dir(docs)),
      server,
      session,
    );
    sync = SyncEngine(visites, db, session);
  }

  final AppDatabase db;
  final _Keystore keystore;
  final RoutedAdapter http;
  final FakeVisitesServer server;
  final MemoryTokenStore tokens = MemoryTokenStore();
  late final SessionScope session;
  late final LiveAuthRepository auth;
  late final VisitesRepositoryImpl visites;
  late final SyncEngine sync;
}

void main() {
  late Directory docs;
  late File dbFile;

  setUp(() {
    docs = Directory.systemTemp.createTempSync('rdex_e2e');
    dbFile = File('${docs.path}${Platform.pathSeparator}rdex.sqlite');
  });
  tearDown(() => docs.deleteSync(recursive: true));

  test(
      'online once → restart offline → fiche + PDF → restart → reconnect '
      '→ synchronized once, no duplicate', () async {
    final keystore = _Keystore();
    final server = FakeVisitesServer();

    // 1. First launch, online sign-in.
    final online = _App(
      dbFile,
      docs,
      keystore,
      RoutedAdapter({
        'POST login': (
          200,
          {
            'data': {'token': '7|tok'}
          }
        ),
        'GET user': (
          200,
          {
            'data': {
              'matricule': '012345',
              'nomPrenom': 'BENALI Karim',
              'structure': {'nom': 'CDE ALGER', 'code': '01'},
              'role': 'Ingénieur',
            }
          }
        ),
        'GET privilege/affaire_site': (
          200,
          affaireSitePrivilegeOk,
        ),
      }),
      server,
    );
    await online.auth.signIn(matricule: '012345', password: 'S3cret!');
    await online.auth.signOut();
    await online.db.close();

    // 2. Restart without network: offline sign-in, no request at all.
    final offlineHttp = RoutedAdapter({});
    final offline = _App(dbFile, docs, keystore, offlineHttp, server);
    final engineer = await offline.auth
        .signInOffline(matricule: '012345', password: 'S3cret!');
    expect(engineer.offline, isTrue);
    offline.session.update(matricule: engineer.matricule, offline: true);
    await offline.visites.useAccount(engineer.matricule);

    // 3. Create, fill and save a fiche; request the validation; PDF.
    final created = await offline.visites.createDraft(
      context: const VisiteContext(affaireCode: '0101', siteCode: '0001'),
      numeroVisite: 1,
    );
    final c = completeDraft();
    await offline.visites.saveLocal(
      created.copyWith(
        header: c.header,
        blocs: c.blocs,
        presences: c.presences,
        checklist: c.checklist,
      ),
    );
    expect(
      await offline.visites.requestValidation(created.localId),
      isA<ValidationQueued>(),
    );
    final emergency =
        await offline.visites.createEmergencyDraft(structureName: 'CDE ALGER');
    final pdf = await buildVisitePdf(
      VisitePdfData(
          visite: (await offline.visites.findLocal(created.localId))!),
      VisitePdfAssets(
        regular: pw.Font.ttf(_font('URWBookman-Light')),
        bold: pw.Font.ttf(_font('URWBookman-Demi')),
        italic: pw.Font.ttf(_font('URWBookman-LightItalic')),
        boldItalic: pw.Font.ttf(_font('URWBookman-DemiItalic')),
        logo: File('assets/pdf/ctc_logo.png').readAsBytesSync(),
      ),
    );
    expect(pdf.length, greaterThan(10000));
    expect(offlineHttp.requests, isEmpty, reason: 'nothing sent offline');
    expect(server.calls, isEmpty);
    await offline.db.close();

    // 4. Restart: everything is still there.
    final restarted = _App(dbFile, docs, keystore, RoutedAdapter({}), server);
    restarted.session.update(matricule: '012345', offline: true);
    await restarted.visites.useAccount('012345');
    final kept = (await restarted.visites.findLocal(created.localId))!;
    expect(kept.numeroLocal, created.numeroLocal);
    expect(kept.presences, c.presences);
    expect(kept.validationPending, isTrue);
    expect(
      (await restarted.visites.findLocal(emergency.localId))!.urgenceRef,
      emergency.urgenceRef,
    );

    // 5. Back online: synchronize twice — one creation only.
    restarted.session.update(matricule: '012345', offline: false);
    final first = await restarted.sync.run();
    final second = await restarted.sync.run();
    expect(first.sent, 1, reason: 'the emergency fiche waits for a link');
    expect(second.sent, 0);
    expect(server.stores, 1, reason: 'no duplicate');
    final synced = (await restarted.visites.findLocal(created.localId))!;
    expect(synced.syncState, VisiteSyncState.synced);
    expect(synced.status, VisiteStatus.aValider);
    expect(synced.localId, created.localId, reason: 'same fiche');
    await restarted.db.close();
  });
}

ByteData _font(String name) =>
    ByteData.sublistView(File('assets/fonts/$name.ttf').readAsBytesSync());
