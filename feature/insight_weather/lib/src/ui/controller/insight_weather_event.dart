part of 'insight_weather_controller.dart';

sealed class InsightWeatherEvent {
  const InsightWeatherEvent._();

  const factory InsightWeatherEvent.load() = _LoadInsightWeatherEvent;
}

class _LoadInsightWeatherEvent extends InsightWeatherEvent {
  const _LoadInsightWeatherEvent() : super._();
}
