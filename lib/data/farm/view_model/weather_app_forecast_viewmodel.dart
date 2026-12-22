import 'dart:core';

import 'package:farmassist/data/farm/api/openweathermap_weather_api.dart';
import 'package:farmassist/data/farm/models/Forecast.dart';
import 'package:farmassist/data/farm/models/Weather.dart';
import 'package:farmassist/data/farm/services/forecast_service.dart';
import 'package:farmassist/data/farm/utils/WeatherIconMapper.dart';
import 'package:farmassist/data/farm/utils/weather_strings.dart';
import 'package:farmassist/data/farm/utils/weather_temp.dart';
import 'package:flutter/cupertino.dart';

class ForecastViewModel with ChangeNotifier {
  bool isRequestPending = false;
  bool isWeatherLoaded = false;
  bool isRequestError = false;

  WeatherCondition? _condition;
  String? _description;
  String? _iconCode;
  double? _minTemp;
  double? _maxTemp;
  double? _temp;
  double? _feelsLike;
  int? _locationId;
  DateTime? _lastUpdated;
  String? _city;
  double? _latitude;
  double? _longitude;
  List<Weather>? _daily;
  bool? _isDayTime;

  WeatherCondition? get condition => _condition;
  IconData get iconData => getIconData(_iconCode ?? '01d');
  String? get description => _description;
  String? get iconCode => _iconCode;
  double? get minTemp => _minTemp;
  double? get maxTemp => _maxTemp;
  double? get temp => _temp;
  double? get feelsLike => _feelsLike;
  int? get locationId => _locationId;
  DateTime? get lastUpdated => _lastUpdated;
  String? get city => _city;
  double? get longitude => _longitude;
  double? get latitide => _latitude;
  bool? get isDaytime => _isDayTime;
  List<Weather>? get daily => _daily;

  late final ForecastService forecastService;

  ForecastViewModel() {
    forecastService = ForecastService(OpenWeatherMapWeatherApi());
  }

  Future<Forecast?> getLatestWeather(String city) async {
    setRequestPendingState(true);
    isRequestError = false;

    Forecast? latest;
    try {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      latest = await forecastService.getWeather(city);
    } catch (_) {
      isRequestError = true;
    }

    isWeatherLoaded = true;
    updateModel(latest, city);
    setRequestPendingState(false);
    notifyListeners();
    return latest;
  }

  void setRequestPendingState(bool isPending) {
    isRequestPending = isPending;
    notifyListeners();
  }

  void updateModel(Forecast? forecast, String city) {
    if (isRequestError || forecast == null) {
      _daily = null;
      return;
    }

    _condition = forecast.current.condition;
    _city = forecast.city ?? city;
    _iconCode = forecast.current.iconCode;
    _description = Strings.toTitleCase(forecast.current.description);
    _lastUpdated = forecast.lastUpdated;
    _temp = TemperatureConvert.kelvinToCelsius(forecast.current.temp);
    _feelsLike =
        TemperatureConvert.kelvinToCelsius(forecast.current.feelLikeTemp);
    _longitude = forecast.longitude;
    _latitude = forecast.latitude;
    _daily = forecast.daily;
    _isDayTime = forecast.isDayTime;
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
