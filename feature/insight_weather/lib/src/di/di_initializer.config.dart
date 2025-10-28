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
import 'package:insight_weather/src/data/remote_client/insight_weather_remote_client.dart'
    as _i183;
import 'package:insight_weather/src/data/repository/insight_weather_repository.dart'
    as _i973;
import 'package:insight_weather/src/ui/controller/insight_weather_controller.dart'
    as _i341;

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
    gh.factory<_i183.InsightWeatherRemoteClient>(
        () => _i183.InsightWeatherRemoteClient(gh<_i361.Dio>()));
    gh.factory<_i973.InsightWeatherRepository>(() =>
        _i973.InsightWeatherRepository(gh<_i183.InsightWeatherRemoteClient>()));
    gh.factory<_i341.InsightWeatherController>(() =>
        _i341.InsightWeatherController(gh<_i973.InsightWeatherRepository>()));
    return this;
  }
}
