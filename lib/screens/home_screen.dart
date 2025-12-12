import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/current_weather_card.dart';
import '../widgets/hourly_forecast_list.dart';
import 'search_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WeatherProvider>().fetchWeatherByLocation();
    });
  }

  LinearGradient _getBackgroundGradient(String? description) {

    if (description == null) return const LinearGradient(colors: [Colors.blue, Colors.lightBlue]);
    String desc = description.toLowerCase();
    if (desc.contains('rain')) return const LinearGradient(colors: [Color(0xFF4b6cb7), Color(0xFF182848)]);
    if (desc.contains('clear')) return const LinearGradient(colors: [Color(0xFF2980B9), Color(0xFF6DD5FA)]);
    if (desc.contains('cloud')) return const LinearGradient(colors: [Color(0xFF304352), Color(0xFFd7d2cc)]);
    return const LinearGradient(colors: [Color(0xFF373B44), Color(0xFF4286f4)]);
  }

  @override
  Widget build(BuildContext context) {
    final weatherProvider = context.watch<WeatherProvider>();

    return Scaffold(
      // Thêm Menu bên trái (Drawer) để vào Cài đặt
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.cloud, size: 50, color: Colors.white),
                  SizedBox(height: 10),
                  Text("Weather App", style: TextStyle(color: Colors.white, fontSize: 20)),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Trang chủ'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Cài đặt'),
              onTap: () {
                Navigator.pop(context); // Đóng menu
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
              },
            ),
          ],
        ),
      ),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white), // Màu icon menu
        title: const Text('Weather App', style: TextStyle(color: Colors.white)),
        actions: [
          // Nút tìm kiếm chuyển sang màn hình riêng
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen()));
            },
          ),
          IconButton(
            icon: const Icon(Icons.my_location, color: Colors.white),
            onPressed: () => weatherProvider.fetchWeatherByLocation(),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: _getBackgroundGradient(weatherProvider.currentWeather?.description),
        ),
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
          child: weatherProvider.isLoading
              ? const Center(child: CircularProgressIndicator(color: Colors.white))
              : weatherProvider.error.isNotEmpty
              ? Center(child: Text(weatherProvider.error, style: const TextStyle(color: Colors.white)))
              : SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                if (weatherProvider.currentWeather != null) ...[
                  CurrentWeatherCard(weather: weatherProvider.currentWeather!),
                  const SizedBox(height: 30),
                  HourlyForecastList(forecastList: weatherProvider.forecast),
                ] else
                  const Center(child: Text("Nhấn kính lúp để tìm kiếm", style: TextStyle(color: Colors.white))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}