import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:insight_weather/src/data/model/insight_weather_response.dart';
import 'package:retrofit/retrofit.dart';

part 'insight_weather_remote_client.g.dart';

@injectable
@RestApi()
abstract class InsightWeatherRemoteClient {
  @factoryMethod
  factory InsightWeatherRemoteClient(Dio dio) = _InsightWeatherRemoteClient;

  @GET('/insight_weather/')
  Future<InsightWeatherResponse> getInsightWeather();
}
