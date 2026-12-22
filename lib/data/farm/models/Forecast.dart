import 'package:farmassist/data/farm/models/Weather.dart';

class Forecast {
  final DateTime lastUpdated;
  final double longitude;
  final double latitude;
  final List<Weather> daily;
  final Weather current;
  final bool isDayTime;
  String? city;

  Forecast({
    required this.lastUpdated,
    required this.longitude,
    required this.latitude,
    this.daily = const [],
    required this.current,
    this.city,
    required this.isDayTime,
  });

  static Forecast fromJson(dynamic json) {
    final weather = json['current']['weather'][0];
    final date = DateTime.fromMillisecondsSinceEpoch(
      (json['current']['dt'] as int) * 1000,
      isUtc: true,
    );
    final sunrise = DateTime.fromMillisecondsSinceEpoch(
      (json['current']['sunrise'] as int) * 1000,
      isUtc: true,
    );
    final sunset = DateTime.fromMillisecondsSinceEpoch(
      (json['current']['sunset'] as int) * 1000,
      isUtc: true,
    );

    final bool isDay = date.isAfter(sunrise) && date.isBefore(sunset);

    final List<Weather> tempDaily = [];
    if (json['daily'] != null) {
      final List items = json['daily'] as List;
      tempDaily.addAll(
        items
            .map((item) => Weather.fromDailyJson(item))
            .toList()
            .skip(1)
            .take(6),
      );
    }

    final currentForecast = Weather(
      cloudiness: int.parse(json['current']['clouds'].toString()),
      temp: (json['current']['temp'] as num).toDouble(),
      iconCode: weather['icon'] as String,
      condition: Weather.mapStringToWeatherCondition(
        weather['main'] as String,
        int.parse(json['current']['clouds'].toString()),
      ),
      description: weather['description'] as String,
      feelLikeTemp: (json['current']['feels_like'] as num).toDouble(),
      date: date,
    );

    return Forecast(
      lastUpdated: DateTime.now(),
      current: currentForecast,
      latitude: (json['lat'] as num).toDouble(),
      longitude: (json['lon'] as num).toDouble(),
      daily: tempDaily,
      isDayTime: isDay,
    );
  }
}
