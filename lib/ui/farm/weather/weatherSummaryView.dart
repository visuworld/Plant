import 'package:farmassist/data/farm/models/Weather.dart';
import 'package:farmassist/data/farm/view_model/weather_app_forecast_viewmodel.dart';
import 'package:flutter/material.dart';

class WeatherSummary extends StatelessWidget {
  const WeatherSummary({
    super.key,
    this.model,
    this.condition,
    this.temp,
    this.feelsLike,
    this.isdayTime,
    this.iconData,
  });

  final ForecastViewModel? model;
  final WeatherCondition? condition;
  final double? temp;
  final double? feelsLike;
  final bool? isdayTime;
  final IconData? iconData;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: Column(
              children: [
                Text(
                  '${_formatTemperature(temp)}°C',
                  style: const TextStyle(
                    fontSize: 50,
                    color: Colors.white,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                Text(
                  'Feels like ${_formatTemperature(feelsLike)}°C',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.only(bottom: 30.0),
            child: Icon(
              iconData ?? Icons.wb_sunny_outlined,
              size: 60.0,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  String _formatTemperature(double? t) {
    return t == null ? '--' : t.round().toString();
  }
}
