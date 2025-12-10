import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../../weather/models/weather_model.dart';

class FavoritesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final fav = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Favorite Cities")),
      body: fav.favorites.isEmpty
          ? Center(
        child: Text(
          "No favorites yet",
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        itemCount: fav.favorites.length,
        itemBuilder: (context, index) {
          Weather w = fav.favorites[index];

          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text(w.cityName),
              subtitle: Text(
                "${w.temp.toStringAsFixed(1)}°C • ${w.description}",
              ),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // UPDATE ✔
                  IconButton(
                    icon: Icon(Icons.refresh, color: Colors.blue),
                    onPressed: () async {
                      // Refresh weather using provider
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Updating ${w.cityName}..."),
                          duration: Duration(seconds: 1),
                        ),
                      );

                      // call update from provider
                      fav.updateFavorite(w);
                    },
                  ),

                  // DELETE ✔
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      fav.removeFavorite(w.cityName);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${w.cityName} removed"),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
