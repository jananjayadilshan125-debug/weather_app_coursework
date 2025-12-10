import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/constants.dart';
import 'core/services/api_service.dart';

// Providers
import 'features/weather/providers/weather_provider.dart';
import 'features/favorites/providers/favorites_provider.dart';

// Screens
import 'features/weather/screens/home_screen.dart';
import 'features/auth/screens/login_screen.dart';   // <-- Add this import

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Open Hive box
  final box = await Hive.openBox(HIVE_BOX_FAVORITES);

  // Optional: Clear old data for testing
  await box.clear();

  // Add dummy weather data ONCE
  if (box.isEmpty) {
    await box.put('Colombo', {
      'name': 'Colombo',
      'temp': 30.0,
      'dt': DateTime.now().millisecondsSinceEpoch ~/ 1000,
      'description': 'Clear sky',
      'icon': '01d',
      'lat': 6.9271,
      'lon': 79.8612,
    });
  }

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final ApiService _apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => WeatherProvider(apiService: _apiService),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Coursework Weather App',
        theme: ThemeData(
          primarySwatch: Colors.indigo,
        ),

        // START APP WITH LOGIN SCREEN
        home: LoginScreen(),
      ),
    );
  }
}
