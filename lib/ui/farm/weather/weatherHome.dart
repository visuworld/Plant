import 'package:farmassist/data/farm/models/Weather.dart';
import 'package:farmassist/data/farm/view_model/cityEntryViewModel.dart';
import 'package:farmassist/data/farm/view_model/weather_app_forecast_viewmodel.dart';
import 'package:farmassist/ui/farm/weather/weatherSummaryView.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'cityEntryView.dart';
import 'gradient.dart';

class WeatherHome extends StatefulWidget {
  const WeatherHome({super.key});

  @override
  State<WeatherHome> createState() => _WeatherHomeState();
}

class _WeatherHomeState extends State<WeatherHome> {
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
        height: 225,
        child: RefreshIndicator(
          color: Colors.transparent,
          backgroundColor: Colors.transparent,
          onRefresh: () => refreshWeather(weatherViewModel, context),
          child: ListView(
            children: <Widget>[
              CityEntryView(),
              weatherViewModel.isRequestPending
                  ? buildBusyIndicator()
                  : weatherViewModel.isRequestError
                      ? const Center(
                          child: Text(
                            'Ooops...something went wrong',
                            style:
                                TextStyle(fontSize: 21, color: Colors.white),
                          ),
                        )
                      : Column(
                          children: [
                            WeatherSummary(
                              condition: weatherViewModel.condition,
                              temp: weatherViewModel.temp,
                              feelsLike: weatherViewModel.feelsLike,
                              isdayTime: weatherViewModel.isDaytime,
                              iconData: weatherViewModel.iconData,
                            ),
                          ],
                        ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildBusyIndicator() {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
        ),
        SizedBox(height: 20),
        Text(
          'Please Wait...',
          style: TextStyle(
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.w300,
          ),
        ),
      ],
    );
  }

  Future<void> refreshWeather(
      ForecastViewModel weatherVM, BuildContext context) {
    final String city =
        Provider.of<CityEntryViewModel>(context, listen: false).city ??
            'Kuala Lumpur';
    return weatherVM.getLatestWeather(city);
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
