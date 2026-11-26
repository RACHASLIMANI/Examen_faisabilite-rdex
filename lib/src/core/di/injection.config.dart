// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:visite_pre_rdex/src/core/config/app_environment.dart' as _i227;
import 'package:visite_pre_rdex/src/core/database/app_database.dart' as _i675;
import 'package:visite_pre_rdex/src/core/di/injection.dart' as _i942;
import 'package:visite_pre_rdex/src/core/security/session_events.dart' as _i675;
import 'package:visite_pre_rdex/src/core/security/session_scope.dart' as _i1051;
import 'package:visite_pre_rdex/src/core/security/token_store.dart' as _i477;
import 'package:visite_pre_rdex/src/features/affaires/data/demo/demo_affaires_repository.dart'
    as _i972;
import 'package:visite_pre_rdex/src/features/affaires/data/live/live_affaires_repository.dart'
    as _i77;
import 'package:visite_pre_rdex/src/features/affaires/domain/repositories/affaires_repository.dart'
    as _i834;
import 'package:visite_pre_rdex/src/features/auth/data/demo/demo_auth_repository.dart'
    as _i809;
import 'package:visite_pre_rdex/src/features/auth/data/live/live_auth_repository.dart'
    as _i334;
import 'package:visite_pre_rdex/src/features/auth/data/local/offline_accounts.dart'
    as _i88;
import 'package:visite_pre_rdex/src/features/auth/domain/repositories/auth_repository.dart'
    as _i141;
import 'package:visite_pre_rdex/src/features/fiches/data/demo/demo_fiches_repository.dart'
    as _i180;
import 'package:visite_pre_rdex/src/features/fiches/data/live/unavailable_fiches_repository.dart'
    as _i184;
import 'package:visite_pre_rdex/src/features/fiches/domain/repositories/fiches_repository.dart'
    as _i191;
import 'package:visite_pre_rdex/src/features/synchronization/data/sync_engine.dart'
    as _i397;
import 'package:visite_pre_rdex/src/features/visites/data/demo/demo_visites_remote.dart'
    as _i513;
import 'package:visite_pre_rdex/src/features/visites/data/local/visite_local_store.dart'
    as _i940;
import 'package:visite_pre_rdex/src/features/visites/data/pdf/visite_report_service.dart'
    as _i429;
import 'package:visite_pre_rdex/src/features/visites/data/remote/live_visites_remote.dart'
    as _i614;
import 'package:visite_pre_rdex/src/features/visites/data/remote/visites_api.dart'
    as _i708;
import 'package:visite_pre_rdex/src/features/visites/data/visites_remote.dart'
    as _i651;
import 'package:visite_pre_rdex/src/features/visites/data/visites_repository_impl.dart'
    as _i106;
import 'package:visite_pre_rdex/src/features/visites/domain/repositories/visite_report_generator.dart'
    as _i935;
import 'package:visite_pre_rdex/src/features/visites/domain/repositories/visites_repository.dart'
    as _i712;

const String _demo = 'demo';
const String _live = 'live';

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final coreModule = _$CoreModule();
    final databaseModule = _$DatabaseModule();
    gh.lazySingleton<_i558.FlutterSecureStorage>(
        () => coreModule.secureStorage);
    gh.lazySingleton<_i675.SessionEvents>(
      () => _i675.SessionEvents(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i1051.SessionScope>(() => _i1051.SessionScope());
    gh.lazySingleton<_i940.VisitesDirectory>(() => _i940.VisitesDirectory());
    gh.lazySingleton<_i141.AuthRepository>(
      () => _i809.DemoAuthRepository(),
      registerFor: {_demo},
    );
    gh.lazySingleton<_i651.VisitesRemote>(
      () => _i513.DemoVisitesRemote(),
      registerFor: {_demo},
    );
    gh.lazySingleton<_i675.AppDatabase>(
      () => databaseModule.demoDatabase(),
      registerFor: {_demo},
    );
    gh.lazySingleton<_i180.DemoFichesRepository>(
      () => _i180.DemoFichesRepository(),
      registerFor: {_demo},
    );
    gh.lazySingleton<_i477.TokenStore>(
        () => _i477.SecureTokenStore(gh<_i558.FlutterSecureStorage>()));
    gh.lazySingleton<_i191.FichesRepository>(
      () => coreModule.fichesRepository(gh<_i180.DemoFichesRepository>()),
      registerFor: {_demo},
    );
    gh.lazySingleton<_i834.AffairesRepository>(
      () => _i972.DemoAffairesRepository(),
      registerFor: {_demo},
    );
    gh.lazySingleton<_i675.AppDatabase>(
      () => databaseModule.liveDatabase(),
      registerFor: {_live},
    );
    gh.lazySingleton<_i191.FichesRepository>(
      () => _i184.UnavailableFichesRepository(),
      registerFor: {_live},
    );
    gh.lazySingleton<_i940.VisiteLocalStore>(() => _i940.DriftVisiteLocalStore(
          gh<_i675.AppDatabase>(),
          gh<_i940.VisitesDirectory>(),
        ));
    gh.lazySingleton<_i361.Dio>(() => coreModule.dio(
          gh<_i227.AppEnvironment>(),
          gh<_i477.TokenStore>(),
          gh<_i675.SessionEvents>(),
        ));
    gh.lazySingleton<_i834.AffairesRepository>(
      () => _i77.LiveAffairesRepository(
        gh<_i361.Dio>(),
        gh<_i675.AppDatabase>(),
        gh<_i1051.SessionScope>(),
      ),
      registerFor: {_live},
    );
    gh.lazySingleton<_i935.VisiteReportGenerator>(
        () => _i429.VisiteReportService(gh<_i361.Dio>()));
    gh.lazySingleton<_i88.OfflineAccounts>(() => _i88.OfflineAccounts(
          gh<_i675.AppDatabase>(),
          gh<_i558.FlutterSecureStorage>(),
        ));
    gh.lazySingleton<_i708.VisitesApi>(
      () => _i708.VisitesApi(gh<_i361.Dio>()),
      registerFor: {_live},
    );
    gh.lazySingleton<_i141.AuthRepository>(
      () => _i334.LiveAuthRepository(
        gh<_i361.Dio>(),
        gh<_i477.TokenStore>(),
        gh<_i558.FlutterSecureStorage>(),
        gh<_i88.OfflineAccounts>(),
      ),
      registerFor: {_live},
    );
    gh.lazySingleton<_i651.VisitesRemote>(
      () => _i614.LiveVisitesRemote(gh<_i708.VisitesApi>()),
      registerFor: {_live},
    );
    gh.lazySingleton<_i712.VisitesRepository>(() => _i106.VisitesRepositoryImpl(
          gh<_i940.VisiteLocalStore>(),
          gh<_i651.VisitesRemote>(),
          gh<_i1051.SessionScope>(),
        ));
    gh.lazySingleton<_i397.SyncEngine>(() => _i397.SyncEngine(
          gh<_i712.VisitesRepository>(),
          gh<_i675.AppDatabase>(),
          gh<_i1051.SessionScope>(),
        ));
    return this;
  }
}

class _$CoreModule extends _i942.CoreModule {}

class _$DatabaseModule extends _i675.DatabaseModule {}
