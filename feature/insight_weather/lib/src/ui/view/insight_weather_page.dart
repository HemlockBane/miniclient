import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insight_weather/src/data/model/temperature.dart';
import 'package:insight_weather/src/ui/controller/insight_weather_controller.dart';
import 'package:tide_di/tide_di.dart';

class InsightWeatherPage extends StatelessWidget {
  const InsightWeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di<InsightWeatherController>(),
      child: const _InsightWeatherView(),
    );
  }
}

class _InsightWeatherView extends StatelessWidget {
  const _InsightWeatherView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<InsightWeatherController, InsightWeatherState>(
        builder: (context, state) {
          return switch (state) {
            LoadingInsightWeatherState() => const _LoadingView(),
            SuccessInsightWeatherState() => _TemperatureListView(
                temperatures: state.temperatures,
              ),
            ErrorInsightWeatherState() => const _ErrorView(),
          };
        },
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('An error occurred while fetching the data.'),
    );
  }
}

class _TemperatureListView extends StatelessWidget {
  const _TemperatureListView({
    super.key,
    required this.temperatures,
  });

  final List<Temperature> temperatures;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: temperatures.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) {
        final temperature = temperatures[index];
        return ListTile(
          title: Text('Sol: ${temperature.sol}'),
          subtitle:
              Text('min: ${temperature.min}°C, max: ${temperature.max}°C'),
          leading: Icon(Icons.thermostat_outlined),
        );
      },
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator());
  }
}
