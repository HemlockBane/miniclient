import 'package:get_it/get_it.dart';
import 'package:tide_di/src/tide_di_initializer.dart';

abstract class DIContainer {
  T call<T extends Object>({dynamic parameter, String? name});

  bool isRegistered<T extends Object>({String? name});
}

//==========================================================================

final _getIt = GetIt.instance;

class _TideDIContainer implements DIContainer {
  const _TideDIContainer(this._getIt);

  final GetIt _getIt;

  @override
  T call<T extends Object>({dynamic parameter, String? name}) =>
      _getIt<T>(param1: parameter, instanceName: name);

  @override
  bool isRegistered<T extends Object>({String? name}) =>
      _getIt.isRegistered<T>(instanceName: name);
}

//==========================================================================

final di = _TideDIContainer(_getIt);

Future<DIContainer> initializeDI(
  List<TideDIInitializer> initializers,
) async {
  for (final initializer in initializers) {
    await initializer.init(_getIt);
  }
  return di;
}
