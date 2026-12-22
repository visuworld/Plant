import 'package:farmassist/data/farm/utils/WeatherIconMapper.dart';
import 'package:flutter/material.dart';

enum WeatherCondition {
  thunderstorm,
  drizzle,
  rain,
  snow,
  atmosphere,
  mist,
  fog,
  lightCloud,
  heavyCloud,
  clear,
  unknown
}

class Weather {
  final WeatherCondition condition;
  final String description;
  final String iconCode;
  final double temp;
  final double feelLikeTemp;
  final int cloudiness;
  final DateTime date;

  Weather({
    required this.condition,
    required this.description,
    required this.iconCode,
    required this.temp,
    required this.feelLikeTemp,
    required this.cloudiness,
    required this.date,
  });

  static Weather fromDailyJson(dynamic daily) {
    final int cloudiness = (daily['clouds'] as num).toInt();
    final weather = daily['weather'][0];

    return Weather(
      condition:
          mapStringToWeatherCondition(weather['main'] as String, cloudiness),
      description: weather['description'] as String,
      cloudiness: cloudiness,
      iconCode: weather['icon'] as String,
      temp: (daily['temp']['day'] as num).toDouble(),
      date: DateTime.fromMillisecondsSinceEpoch(
        (daily['dt'] as int) * 1000,
        isUtc: true,
      ),
      feelLikeTemp: (daily['feels_like']['day'] as num).toDouble(),
    );
  }

  static WeatherCondition mapStringToWeatherCondition(
      String input, int cloudiness) {
    switch (input) {
      case 'Thunderstorm':
        return WeatherCondition.thunderstorm;
      case 'Drizzle':
        return WeatherCondition.drizzle;
      case 'Rain':
        return WeatherCondition.rain;
      case 'Snow':
        return WeatherCondition.snow;
      case 'Clear':
        return WeatherCondition.clear;
      case 'Clouds':
        return (cloudiness >= 85)
            ? WeatherCondition.heavyCloud
            : WeatherCondition.lightCloud;
      case 'Mist':
        return WeatherCondition.mist;
      case 'fog':
        return WeatherCondition.fog;
      case 'Smoke':
      case 'Haze':
      case 'Dust':
      case 'Sand':
      case 'Ash':
      case 'Squall':
      case 'Tornado':
        return WeatherCondition.atmosphere;
      default:
        return WeatherCondition.unknown;
    }
  }

  IconData getIconData(String iconCode) {
    switch (iconCode) {
      case '01d':
        return WeatherIcons.clear_day;
      case '01n':
        return WeatherIcons.clear_night;
      case '02d':
      case '02n':
        return WeatherIcons.few_clouds_day;
      case '03d':
      case '04d':
        return WeatherIcons.clouds_day;
      case '03n':
      case '04n':
        return WeatherIcons.clear_night;
      case '09d':
        return WeatherIcons.shower_rain_day;
      case '09n':
        return WeatherIcons.shower_rain_night;
      case '10d':
        return WeatherIcons.rain_day;
      case '10n':
        return WeatherIcons.rain_night;
      case '11d':
        return WeatherIcons.thunder_storm_day;
      case '11n':
        return WeatherIcons.thunder_storm_night;
      case '13d':
        return WeatherIcons.snow_day;
      case '13n':
        return WeatherIcons.snow_night;
      case '50d':
        return WeatherIcons.mist_day;
      case '50n':
        return WeatherIcons.mist_night;
      default:
        return WeatherIcons.clear_day;
    }
  }
}
