import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:tide_remote_client/src/di/di_parameter_name.dart';
import 'package:tide_remote_client/src/remote_client/auth_interceptor.dart';

@module
abstract class DioModule {
  @Named(RemoteClientDiParameterName.publicApiKey)
  String get publicApiKey {
    return const String.fromEnvironment(
      'API_KEY',
      defaultValue: 'DEMO_KEY',
    );
  }

  @Named(RemoteClientDiParameterName.baseUrl)
  String get baseUrl {
    return const String.fromEnvironment(
      'BASE_URL',
      defaultValue: 'https://api.nasa.gov/',
    );
  }

  @lazySingleton
  Dio dio(
    @Named(RemoteClientDiParameterName.baseUrl) String baseUrl,
    AuthInterceptor authInterceptor,
  ) {
    return Dio(BaseOptions(baseUrl: baseUrl))
      ..interceptors.add(authInterceptor);
  }
}
