enum WeatherType {
  sunny,
  cloudy,
  rainy,
  storm,
  snowy,
  windy,
}

class ForecastModel {
  final String day;
  final int temperature;
  final WeatherType type;

  const ForecastModel({
    required this.day,
    required this.temperature,
    required this.type,
  });
}

class WeatherModel {
  final String city;
  final String country;
  final int temperature;
  final int feelsLike;
  final int humidity;
  final double windSpeed;
  final String description;
  final WeatherType type;
  final List<ForecastModel> forecast;

  const WeatherModel({
    required this.city,
    required this.country,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.description,
    required this.type,
    required this.forecast,
  });
}