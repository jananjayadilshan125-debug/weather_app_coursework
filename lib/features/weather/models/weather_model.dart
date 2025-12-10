class Weather {
  final String cityName;
  final double temp;
  final int dt;
  final String description;
  final String icon;
  final double lat;
  final double lon;
  Weather({
    required this.cityName,
    required this.temp,
    required this.dt,
    required this.description,
    required this.icon,
    required this.lat,
    required this.lon,
  });
  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json["name"] ?? json["cityName"] ?? "Unknown",
      temp: (json["temp"] ?? json["main"]?["temp"] ?? 0).toDouble(),
      dt: json["dt"] ?? 0,
      description: json["description"] ?? json["weather"]?[0]?["description"] ?? "",
      icon: json["icon"] ?? json["weather"]?[0]?["icon"] ?? "",
      lat: (json["lat"] ?? json["coord"]?["lat"] ?? 0).toDouble(),
      lon: (json["lon"] ?? json["coord"]?["lon"] ?? 0).toDouble(),
    );
  }
  Map<String, dynamic> toJson() {
    return {"cityName": cityName,
      "temp": temp,
      "dt": dt,
      "description": description,
      "icon": icon,
      "lat": lat,
      "lon": lon,
    };
  }
}
