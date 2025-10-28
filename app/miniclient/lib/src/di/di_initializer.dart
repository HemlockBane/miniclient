import 'package:insight_weather/insight_weather.dart';
import 'package:tide_di/tide_di.dart';
import 'package:tide_monitoring/tide_monitoring.dart';
import 'package:tide_remote_client/tide_remote_client.dart';

Future<void> initDi() => initializeDI([
      ..._utilityDIInitializers(),
      ..._featureDIInitializers(),
    ]);

List<TideDIInitializer> _utilityDIInitializers() => const [
      MonitoringDiInitializer(),
      RemoteClientDIInitializer(),
    ];

List<TideDIInitializer> _featureDIInitializers() => const [
      InsightWeatherDIInitializer(),
    ];
