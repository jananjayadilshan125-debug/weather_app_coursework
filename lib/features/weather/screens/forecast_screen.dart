import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../../core/services/api_service.dart';
import '../../../core/constants.dart';

class ForecastScreen extends StatefulWidget {
  final String city;
  const ForecastScreen({required this.city});

  @override
  State<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends State<ForecastScreen> {
  final ApiService api = ApiService();
  bool loading = true;
  String? error;
  List entries = [];

  @override
  void initState() {
    super.initState();
    loadForecast();
  }

  Future<void> loadForecast() async {
    try {
      final data = await api.getForecastByCity(widget.city);
      setState(() {
        entries = data['list'];
        loading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Forecast - ${widget.city}'),
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : error != null
          ? Center(child: Text('Error: $error'))
          : ListView.builder(
        itemCount: entries.length,
        itemBuilder: (context, idx) {
          final e = entries[idx];
          final dt = DateTime.fromMillisecondsSinceEpoch((e['dt'] as int) * 1000);
          final temp = e['main']['temp'];
          final desc = (e['weather'] as List).isNotEmpty ? e['weather'][0]['description'] : '';
          return ListTile(
            title: Text('${dt.toLocal()}'),
            subtitle: Text('$desc — $temp °C'),
          );
        },
      ),
    );
  }
}
