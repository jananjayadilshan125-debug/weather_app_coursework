import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../core/constants.dart';
import '../../weather/models/weather_model.dart';
class FavoritesProvider extends ChangeNotifier {
  late Box _box;
  FavoritesProvider() {
    _init();
  }
  Future<void> _init() async {
    _box = await Hive.openBox(HIVE_BOX_FAVORITES);
    notifyListeners();
  }
  /// READ (Get all favorites)
  List<Weather> get favorites {
    return _box.values.map<Weather>((e) {
      final m = Map<String, dynamic>.from(e as Map);
      return Weather.fromJson(m);
    }).toList();
  }
  /// CREATE (Add a new favorite)
  Future<void> addFavorite(Weather weather) async {
    await _box.put(weather.cityName, weather.toJson());
    notifyListeners();
  }
  /// UPDATE (Replace existing favorite data)
  Future<void> updateFavorite(Weather weather) async {
    if (_box.containsKey(weather.cityName)) {
      await _box.put(weather.cityName, weather.toJson());
      notifyListeners();
    }
  }
  /// DELETE (Remove a city from favorites)
  Future<void> removeFavorite(String cityName) async {
    await _box.delete(cityName);
    notifyListeners();
  }
  /// CHECK (Is city already saved?)
  bool isFavorite(String cityName) {
    return _box.containsKey(cityName);
  }
}

