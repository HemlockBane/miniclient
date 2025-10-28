import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:insight_weather/src/data/model/temperature.dart';
import 'package:insight_weather/src/data/repository/insight_weather_repository.dart';

part 'insight_weather_controller.freezed.dart';
part 'insight_weather_event.dart';
part 'insight_weather_state.dart';

@injectable
class InsightWeatherController
    extends Bloc<InsightWeatherEvent, InsightWeatherState> {
  InsightWeatherController(
    this._insightWeatherRepository,
  ) : super(const InsightWeatherState.loading()) {
    on<InsightWeatherEvent>((event, emit) => switch (event) {
          _LoadInsightWeatherEvent() => _onLoad(emit, event),
        });

    add(const InsightWeatherEvent.load());
  }

  final InsightWeatherRepository _insightWeatherRepository;

  Future<void> _onLoad(
    Emitter<InsightWeatherState> emit,
    _LoadInsightWeatherEvent event,
  ) async {
    emit(const InsightWeatherState.loading());

    final result = await _insightWeatherRepository.getInsightWeather();

    emit(
      result.when(
        onSuccess: (temperatures) => InsightWeatherState.success(
          temperatures: temperatures,
        ),
        onFailure: (exception) => InsightWeatherState.error(
          exception: exception,
        ),
      ),
    );
  }
}
