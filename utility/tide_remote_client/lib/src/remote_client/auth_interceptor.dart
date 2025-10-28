import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:tide_remote_client/src/di/di_parameter_name.dart';

@lazySingleton
class AuthInterceptor extends Interceptor {
  AuthInterceptor(
    @Named(RemoteClientDiParameterName.publicApiKey) this._publicApiKey,
  );

  final String _publicApiKey;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.queryParameters['api_key'] = _publicApiKey;
    options.queryParameters['feedtype'] = 'json';
    options.queryParameters['ver'] = '1.0';

    super.onRequest(options, handler);
  }
}
