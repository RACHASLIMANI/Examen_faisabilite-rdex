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
import 'package:flutter_sta/src/core/config/app_environment.dart' as _i928;
import 'package:flutter_sta/src/core/di/injection.dart' as _i1005;
import 'package:flutter_sta/src/core/security/token_store.dart' as _i696;
import 'package:flutter_sta/src/features/affaires/data/demo/demo_affaires_repository.dart'
    as _i795;
import 'package:flutter_sta/src/features/affaires/domain/repositories/affaires_repository.dart'
    as _i963;
import 'package:flutter_sta/src/features/auth/data/demo/demo_auth_repository.dart'
    as _i245;
import 'package:flutter_sta/src/features/auth/domain/repositories/auth_repository.dart'
    as _i1033;
import 'package:flutter_sta/src/features/fiches/data/demo/demo_fiches_repository.dart'
    as _i369;
import 'package:flutter_sta/src/features/fiches/domain/repositories/fiches_repository.dart'
    as _i326;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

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
    gh.lazySingleton<_i963.AffairesRepository>(
      () => _i795.DemoAffairesRepository(),
      registerFor: {_demo},
    );
    gh.lazySingleton<_i369.DemoFichesRepository>(
      () => _i369.DemoFichesRepository(),
      registerFor: {_demo},
    );
    gh.lazySingleton<_i1033.AuthRepository>(
      () => _i245.DemoAuthRepository(),
      registerFor: {_demo},
    );
    gh.lazySingleton<_i696.TokenStore>(
        () => _i696.SecureTokenStore(gh<_i558.FlutterSecureStorage>()));
    gh.lazySingleton<_i326.FichesRepository>(
      () => coreModule.fichesRepository(gh<_i369.DemoFichesRepository>()),
      registerFor: {_demo},
    );
    gh.lazySingleton<_i361.Dio>(() => coreModule.dio(
          gh<_i928.AppEnvironment>(),
          gh<_i696.TokenStore>(),
        ));
    return this;
  }
}

class _$CoreModule extends _i1005.CoreModule {}
