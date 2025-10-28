part of 'insight_weather_controller.dart';

@Freezed()
sealed class InsightWeatherState with _$InsightWeatherState {
  const factory InsightWeatherState.loading() = LoadingInsightWeatherState;

  const factory InsightWeatherState.success({
    required List<Temperature> temperatures,
  }) = SuccessInsightWeatherState;

  const factory InsightWeatherState.error({
    required Exception exception,
  }) = ErrorInsightWeatherState;
}
