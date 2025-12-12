import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();

  void _submitSearch() {
    if (_controller.text.isNotEmpty) {

      Provider.of<WeatherProvider>(context, listen: false)
          .searchWeather(_controller.text);

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tìm kiếm thành phố"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              decoration: InputDecoration(
                labelText: 'Nhập tên thành phố (VD: Hanoi)',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: _submitSearch,
                ),
              ),
              onSubmitted: (_) => _submitSearch(),
            ),
            const SizedBox(height: 20),
            const Text("Các thành phố phổ biến:", style: TextStyle(color: Colors.grey)),
            Expanded(
              child: ListView(
                children: [
                  _buildSuggestion("Ho Chi Minh City"),
                  _buildSuggestion("Hanoi"),
                  _buildSuggestion("Da Nang"),
                  _buildSuggestion("London"),
                  _buildSuggestion("New York"),
                  _buildSuggestion("Tokyo"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuggestion(String city) {
    return ListTile(
      leading: const Icon(Icons.location_city),
      title: Text(city),
      onTap: () {
        _controller.text = city;
        _submitSearch();
      },
    );
  }
}