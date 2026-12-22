class Location {
  final double longitude;
  final double latitude;

  Location({
    required this.longitude,
    required this.latitude,
  });

  static Location fromJson(dynamic json) {
    return Location(
      longitude: (json['coord']['lon'] as num).toDouble(),
      latitude: (json['coord']['lat'] as num).toDouble(),
    );
  }
}
