// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:tide_remote_client/src/di/dio_module.dart' as _i771;
import 'package:tide_remote_client/src/remote_client/auth_interceptor.dart'
    as _i347;

extension GetItInjectableX on _i174.GetIt {
// init ializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final dioModule = _$DioModule();
    gh.factory<String>(
      () => dioModule.publicApiKey,
      instanceName: 'ApiClientPublicApiKey',
    );
    gh.factory<String>(
      () => dioModule.privateApiKey,
      instanceName: 'ApiClientPrivateApiKey',
    );
    gh.lazySingleton<_i347.AuthInterceptor>(() => _i347.AuthInterceptor(
          gh<String>(instanceName: 'ApiClientPrivateApiKey'),
          gh<String>(instanceName: 'ApiClientPublicApiKey'),
        ));
    gh.lazySingleton<_i361.Dio>(
        () => dioModule.dio(gh<_i347.AuthInterceptor>()));
    return this;
  }
}

class _$DioModule extends _i771.DioModule {}
