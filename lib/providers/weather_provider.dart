import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/weather_model.dart';
import '../models/forecast_model.dart';
import '../services/weather_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class WeatherProvider with ChangeNotifier {
  final WeatherService _service = WeatherService();

  WeatherModel? currentWeather;
  List<ForecastDay>? forecast;

  bool isLoading = false;
  String? errorMessage;

  List<String> recentCities = [];
  bool isCelsius = true;

  WeatherProvider() {
    loadSavedCities();
    loadUnitPreference();
  }

  Future<List<Map<String, String>>> searchCities(String query) async {
    return await _service.searchCities(query);
  }

  Future<void> loadWeather(String city) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      currentWeather = await _service.fetchCurrentWeather(city);
      forecast = await _service.fetch5DayForecast(city);

      addRecentCity(city);
    } catch (e) {
      errorMessage = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  Future<WeatherModel> fetchCityWeather(String city) async {
    return await _service.fetchCityWeather(city);
  }

  Future<void> setUnit(bool value) async {
    isCelsius = value;

    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("isCelsius", isCelsius);

    notifyListeners();
  }

  Future<void> loadUnitPreference() async {
    final prefs = await SharedPreferences.getInstance();
    isCelsius = prefs.getBool("isCelsius") ?? true;
    notifyListeners();
  }

  Future<void> addRecentCity(String city) async {
    if (!recentCities.contains(city)) {
      recentCities.insert(0, city);

      if (recentCities.length > 10) {
        recentCities.removeLast();
      }

      await saveCities();
      notifyListeners();
    }
  }

  Future<void> saveCities() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList("recentCities", recentCities);
  }

  Future<void> loadSavedCities() async {
    final prefs = await SharedPreferences.getInstance();
    recentCities = prefs.getStringList("recentCities") ?? [];
    notifyListeners();
  }

  double convertTemp(double value) {
    if (isCelsius) return value;
    return (value * 9 / 5) + 32;
  }

  Future<String?> getDeviceCity() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return null;

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return null;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      final placemarks = await placemarkFromCoordinates(
        pos.latitude,
        pos.longitude,
      );

      if (placemarks.isEmpty) return null;

      return placemarks.first.locality;

    } catch (e) {
      return null;
    }
  }
}
