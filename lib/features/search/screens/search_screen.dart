import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search City')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                labelText: 'City name',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (v) => Navigator.pop(context, v.trim()),
            ),
            SizedBox(height: 12),
            ElevatedButton(
              child: Text('Search'),
              onPressed: () => Navigator.pop(context, _controller.text.trim()),
            ),
            SizedBox(height: 12),
            Text('Dummy cities: London, Colombo, New York'),
          ],
        ),
      ),
    );
  }
}
