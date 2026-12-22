import 'package:farmassist/data/farm/models/Weather.dart';
import 'package:farmassist/data/farm/view_model/weather_app_forecast_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'DailySummaryView.dart';
import 'gradient.dart';

class WeatherHomeStatistics extends StatefulWidget {
  const WeatherHomeStatistics({super.key});

  @override
  State<WeatherHomeStatistics> createState() => _WeatherHomeStatisticsState();
}

class _WeatherHomeStatisticsState extends State<WeatherHomeStatistics> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ForecastViewModel>(
      builder: (context, model, child) => _buildGradientContainer(
        model.condition,
        model.isDaytime,
        buildHomeView(context, model),
      ),
    );
  }

  Widget buildHomeView(BuildContext context, ForecastViewModel model) {
    return Consumer<ForecastViewModel>(
      builder: (context, weatherViewModel, child) => SizedBox(
        height: 160,
        child: ListView(
          children: <Widget>[
            weatherViewModel.daily == null || weatherViewModel.daily!.length < 6
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Text(
                        'Search a city on the News tab to load forecast',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : buildDailySummary(weatherViewModel.daily!),
          ],
        ),
      ),
    );
  }

  Widget buildDailySummary(List<Weather> dailyForecast) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DailySummaryView(weather: dailyForecast[0]),
            DailySummaryView(weather: dailyForecast[1]),
            DailySummaryView(weather: dailyForecast[2]),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DailySummaryView(weather: dailyForecast[3]),
            DailySummaryView(weather: dailyForecast[4]),
            DailySummaryView(weather: dailyForecast[5]),
          ],
        ),
      ],
    );
  }

  GradientContainer _buildGradientContainer(
      WeatherCondition? condition, bool? isDayTime, Widget child) {
    if (isDayTime != null && !isDayTime) {
      return GradientContainer(color: Colors.blueGrey, child: child);
    }
    switch (condition) {
      case WeatherCondition.clear:
      case WeatherCondition.lightCloud:
        return GradientContainer(color: Colors.amber, child: child);
      case WeatherCondition.fog:
      case WeatherCondition.atmosphere:
      case WeatherCondition.rain:
      case WeatherCondition.drizzle:
      case WeatherCondition.mist:
      case WeatherCondition.heavyCloud:
        return GradientContainer(color: Colors.indigo, child: child);
      case WeatherCondition.snow:
        return GradientContainer(color: Colors.lightBlue, child: child);
      case WeatherCondition.thunderstorm:
        return GradientContainer(color: Colors.deepPurple, child: child);
      default:
        return GradientContainer(color: Colors.lightBlue, child: child);
    }
  }
}
