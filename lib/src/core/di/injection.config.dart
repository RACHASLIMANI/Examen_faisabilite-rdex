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
import 'package:visite_pre_rdex/src/core/di/injection.dart' as _i942;
import 'package:visite_pre_rdex/src/core/security/token_store.dart' as _i477;
import 'package:visite_pre_rdex/src/features/affaires/data/demo/demo_affaires_repository.dart'
    as _i972;
import 'package:visite_pre_rdex/src/features/affaires/domain/repositories/affaires_repository.dart'
    as _i834;
import 'package:visite_pre_rdex/src/features/auth/data/demo/demo_auth_repository.dart'
    as _i809;
import 'package:visite_pre_rdex/src/features/auth/domain/repositories/auth_repository.dart'
    as _i141;
import 'package:visite_pre_rdex/src/features/fiches/data/demo/demo_fiches_repository.dart'
    as _i180;
import 'package:visite_pre_rdex/src/features/fiches/domain/repositories/fiches_repository.dart'
    as _i191;

const String _demo = 'demo';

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
    gh.lazySingleton<_i558.FlutterSecureStorage>(
        () => coreModule.secureStorage);
    gh.lazySingleton<_i141.AuthRepository>(
      () => _i809.DemoAuthRepository(),
      registerFor: {_demo},
    );
    gh.lazySingleton<_i180.DemoFichesRepository>(
      () => _i180.DemoFichesRepository(),
      registerFor: {_demo},
    );
    gh.lazySingleton<_i477.TokenStore>(
        () => _i477.SecureTokenStore(gh<_i558.FlutterSecureStorage>()));
    gh.lazySingleton<_i361.Dio>(() => coreModule.dio(
          gh<_i227.AppEnvironment>(),
          gh<_i477.TokenStore>(),
        ));
    gh.lazySingleton<_i191.FichesRepository>(
      () => coreModule.fichesRepository(gh<_i180.DemoFichesRepository>()),
      registerFor: {_demo},
    );
    gh.lazySingleton<_i834.AffairesRepository>(
      () => _i972.DemoAffairesRepository(),
      registerFor: {_demo},
    );
    return this;
  }
}

class _$CoreModule extends _i942.CoreModule {}
