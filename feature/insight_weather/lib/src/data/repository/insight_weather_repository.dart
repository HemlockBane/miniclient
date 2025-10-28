import 'package:injectable/injectable.dart';
import 'package:insight_weather/src/data/model/temperature.dart';
import 'package:insight_weather/src/data/remote_client/insight_weather_remote_client.dart';
import 'package:tide_prelude/tide_prelude.dart';

@injectable
class InsightWeatherRepository {
  const InsightWeatherRepository(this._remoteClient);

  final InsightWeatherRemoteClient _remoteClient;

  Future<Result<List<Temperature>, Exception>> getInsightWeather() async {
    final result = await Result.fromAsync(_remoteClient.getInsightWeather);
    return result.map((response) => response.temperatures);
  }
}
