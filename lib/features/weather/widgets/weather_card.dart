import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import 'package:provider/provider.dart';
import '../../favorites/providers/favorites_provider.dart';

class WeatherCard extends StatelessWidget {
  final Weather weather;
  const WeatherCard({required this.weather});

  @override
  Widget build(BuildContext context) {
    final favProv = Provider.of<FavoritesProvider>(context);

    final isFav = favProv.isFavorite(weather.cityName);

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Text(weather.cityName, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('${weather.temp.toStringAsFixed(1)} °C', style: TextStyle(fontSize: 30)),
            Text(weather.description),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Updated ${DateTime.fromMillisecondsSinceEpoch(weather.dt * 1000).toLocal()}'),
                IconButton(
                  icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: Colors.red),
                  onPressed: () {
                    if (isFav) {
                      favProv.removeFavorite(weather.cityName);
                    } else {
                      favProv.addFavorite(weather);
                    }
                  },
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
