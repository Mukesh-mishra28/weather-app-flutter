class WeatherModel {
  final String cityName;
  final double temperature;
  final String condition;
  final double tempMin;
  final double tempMax;

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.condition,
    required this.tempMin,
    required this.tempMax,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json["name"],
      temperature: json["main"]["temp"].toDouble(),
      condition: json["weather"][0]["main"],
      tempMin: json["main"]["temp_min"].toDouble(),
      tempMax: json["main"]["temp_max"].toDouble(),
    );
  }
}