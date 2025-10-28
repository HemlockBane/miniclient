import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:insight_weather/src/data/model/temperature.dart';

part 'insight_weather_response.freezed.dart';
part 'insight_weather_response.g.dart';

@Freezed()
class InsightWeatherResponse with _$InsightWeatherResponse {
  const factory InsightWeatherResponse({
    @JsonKey(name: 'sol_keys', readValue: _readTemperatures)
    required List<Temperature> temperatures,
  }) = _InsightWeatherResponse;

  factory InsightWeatherResponse.fromJson(Map<String, dynamic> json) =>
      _$InsightWeatherResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => toJson();
}

Object? _readTemperatures(Map<dynamic, dynamic> json, String key) {
  final sols = json[key] as List<dynamic>?;
  return sols?.map((s) {
    return {
      'sol': s,
      'min': json[s]['AT']['mn'],
      'max': json[s]['AT']['mx'],
    };
  }).toList();
}
