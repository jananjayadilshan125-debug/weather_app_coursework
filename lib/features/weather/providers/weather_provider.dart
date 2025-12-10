import 'package:flutter/material.dart';
import '../models/weather_model.dart';

import '../../../core/services/api_service.dart';

class WeatherProvider extends ChangeNotifier {
  final ApiService apiService;
  WeatherProvider({required this.apiService});

  bool isLoading = false;
  Weather? currentWeather;
  String? error;

  Future<void> fetchWeatherByCity(String city) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final data = await apiService.getCurrentWeatherByCity(city);
      currentWeather = Weather.fromJson(data);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
