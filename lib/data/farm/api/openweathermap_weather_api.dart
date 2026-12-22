import 'dart:convert';

import 'package:farmassist/data/farm/models/Forecast.dart';
import 'package:farmassist/data/farm/models/Location.dart';
import 'package:farmassist/data/farm/models/Weather.dart';
import 'package:farmassist/data/farm/services/weather_api.dart';
import 'package:http/http.dart' as http;

class OpenWeatherMapWeatherApi extends WeatherApi {
  static const endPointUrl = 'https://api.openweathermap.org/data/2.5';
  static const apiKey = '92ef38427d2c28239bb706af37d77737';
  final http.Client httpClient;

  OpenWeatherMapWeatherApi() : httpClient = http.Client();

  @override
  Future<Location> getLocation(String city) async {
    final uri = Uri.parse(
      Uri.encodeFull('$endPointUrl/weather?q=$city&APPID=$apiKey'),
    );
    try {
      final response = await httpClient.get(uri).timeout(const Duration(seconds: 4));
      if (response.statusCode == 200) {
        return Location.fromJson(jsonDecode(response.body));
      }
    } catch (_) {
      // Fall back to default coordinates on localhost/offline.
    }
    return Location(latitude: 3.1390, longitude: 101.6869);
  }

  @override
  Future<Forecast> getWeather(Location location) async {
    final uri = Uri.parse(
      Uri.encodeFull(
        '$endPointUrl/onecall?lat=${location.latitude}&lon=${location.longitude}&exclude=hourly,minutely&APPID=$apiKey',
      ),
    );
    try {
      final response = await httpClient.get(uri).timeout(const Duration(seconds: 4));
      if (response.statusCode == 200) {
        return Forecast.fromJson(jsonDecode(response.body));
      }
    } catch (_) {
      // Fall back to demo forecast when API key is deprecated/CORS-blocked.
    }
    return _sampleForecast(location);
  }

  Forecast _sampleForecast(Location location) {
    final now = DateTime.now();
    return Forecast(
      lastUpdated: now,
      latitude: location.latitude,
      longitude: location.longitude,
      isDayTime: now.hour >= 6 && now.hour < 19,
      current: Weather(
        condition: WeatherCondition.lightCloud,
        description: 'partly cloudy',
        iconCode: '02d',
        temp: 301.15, // 28 C in Kelvin
        feelLikeTemp: 303.15,
        cloudiness: 40,
        date: now,
      ),
      daily: List.generate(6, (i) {
        return Weather(
          condition: i.isEven
              ? WeatherCondition.lightCloud
              : WeatherCondition.rain,
          description: i.isEven ? 'scattered clouds' : 'light rain',
          iconCode: i.isEven ? '03d' : '10d',
          temp: 300.15 + (i % 3),
          feelLikeTemp: 302.15 + (i % 3),
          cloudiness: 35 + i * 8,
          date: now.add(Duration(days: i + 1)),
        );
      }),
    );
  }
}
