import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../../search/screens/search_screen.dart';
import '../../favorites/screens/favorites_screen.dart';
import '../widgets/weather_card.dart';
import '../../weather/screens/forecast_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final wp = Provider.of<WeatherProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Weather App'),
        actions: [
          // SEARCH ICON
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () async {
              final city = await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SearchScreen()),
              );
              if (city != null) {
                await wp.fetchWeatherByCity(city);
              }
            },
          ),

          // FAVORITES ICON
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => FavoritesScreen()),
              );
            },
          ),
        ],
      ),

      body: Center(
        child: wp.isLoading
            ? CircularProgressIndicator()

            : wp.error != null
            ? Text('Error: ${wp.error}')

            : wp.currentWeather == null
            ? Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('No city selected'),
            SizedBox(height: 12),
            ElevatedButton(
              child: Text('Search city'),
              onPressed: () async {
                final city = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SearchScreen()),
                );
                if (city != null) {
                  await wp.fetchWeatherByCity(city);
                }
              },
            ),
          ],
        )

            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            WeatherCard(weather: wp.currentWeather!),
            SizedBox(height: 12),
            ElevatedButton(
              child: Text('View 5-day Forecast'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ForecastScreen(
                      city: wp.currentWeather!.cityName,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
