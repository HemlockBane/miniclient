import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:tide_di/tide_di.dart';
import 'package:tide_remote_client/src/di/di_initializer.config.dart';

class RemoteClientDIInitializer extends TideDIInitializer {
  const RemoteClientDIInitializer() : super(_init);
}

@injectableInit
FutureOr<GetIt> _init(GetIt getIt, String? environment) =>
    getIt.init(environment: environment);
