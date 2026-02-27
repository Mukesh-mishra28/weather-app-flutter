import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';
import '../models/forecast_model.dart';

class WeatherService {
  final String apiKey = "344db769dfc7c7ef53f2543a3af00056";

  Future<WeatherModel> fetchCurrentWeather(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception("City not found");
    }

    return WeatherModel.fromJson(jsonDecode(response.body));
  }

  Future<List<ForecastDay>> fetch5DayForecast(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/forecast?q=$city&appid=$apiKey&units=metric";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception("Error fetching forecast");
    }

    final data = jsonDecode(response.body);
    final List list = data["list"];

    Map<String, List<dynamic>> grouped = {};

    for (var item in list) {
      String date = item["dt_txt"].substring(0, 10);
      grouped.putIfAbsent(date, () => []);
      grouped[date]!.add(item);
    }

    List<ForecastDay> forecast = [];

    grouped.forEach((date, items) {
      double minTemp = double.infinity;
      double maxTemp = -double.infinity;

      String icon = items[0]["weather"][0]["icon"];

      for (var hour in items) {
        double tMin = hour["main"]["temp_min"].toDouble();
        double tMax = hour["main"]["temp_max"].toDouble();

        if (tMin < minTemp) minTemp = tMin;
        if (tMax > maxTemp) maxTemp = tMax;
      }

      forecast.add(
        ForecastDay(
          date: items[0]["dt_txt"],
          minTemp: minTemp,
          maxTemp: maxTemp,
          icon: icon,
        ),
      );
    });

    return forecast;
  }

  Future<WeatherModel> fetchCityWeather(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception("City not found");
    }

    return WeatherModel.fromJson(jsonDecode(response.body));
  }

  Future<List<Map<String, String>>> searchCities(String query) async {
    if (query.length < 2) return [];

    final url =
        "https://api.openweathermap.org/geo/1.0/direct?q=$query&limit=10&appid=$apiKey";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) return [];

    final List data = jsonDecode(response.body);

    final List<Map<String, String>> results = [];

    for (var item in data) {
      final name = item["name"]?.toString() ?? "";
      String state = item["state"]?.toString() ?? "";
      final country = item["country"]?.toString() ?? "";

      if (name.isEmpty || country.isEmpty) continue;

      if (RegExp(r'^[0-9]+$').hasMatch(name)) continue;

      if (state.toLowerCase().startsWith("state of ")) {
        state = state.replaceFirst("State of ", "");
      }

      String display = state.isNotEmpty
          ? "$name, $state, $country"
          : "$name, $country";

      if (!results.any((e) => e["display"] == display)) {
        results.add({
          "name": name,
          "state": state,
          "country": country,
          "display": display,
        });
      }
    }

    return results;
  }
}
