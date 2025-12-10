import 'package:dio/dio.dart';
import '../constants.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: OPENWEATHER_BASE));

  Future<Map<String, dynamic>> getCurrentWeatherByCity(String city) async {
    final resp = await _dio.get('/weather', queryParameters: {
      'q': city,
      'appid': OPENWEATHER_API_KEY,
      'units': 'metric'
    });
    return resp.data;
  }

  Future<Map<String, dynamic>> getCurrentWeatherByCoords(double lat, double lon) async {
    final resp = await _dio.get('/weather', queryParameters: {
      'lat': lat,
      'lon': lon,
      'appid': OPENWEATHER_API_KEY,
      'units': 'metric'
    });
    return resp.data;
  }

  Future<Map<String, dynamic>> getForecastByCity(String city) async {
    final resp = await _dio.get('/forecast', queryParameters: {
      'q': city,
      'appid': OPENWEATHER_API_KEY,
      'units': 'metric'
    });
    return resp.data;
  }
}
