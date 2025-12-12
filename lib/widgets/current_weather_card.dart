import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/weather_model.dart';
import 'package:intl/intl.dart'; // Để format ngày giờ

class CurrentWeatherCard extends StatelessWidget {
  final WeatherModel weather;

  const CurrentWeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // 1. Tên thành phố và Ngày giờ
        Text(
          weather.cityName,
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          DateFormat('EEEE, d MMMM').format(weather.dateTime),
          style: const TextStyle(fontSize: 16, color: Colors.white70),
        ),
        const SizedBox(height: 20),

        // 2. Icon và Nhiệt độ
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CachedNetworkImage(
              imageUrl: 'https://openweathermap.org/img/wn/${weather.icon}@2x.png',
              width: 100,
              height: 100,
              placeholder: (context, url) => const CircularProgressIndicator(),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
            Text(
              '${weather.temperature.toStringAsFixed(1)}°',
              style: const TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),

        // 3. Mô tả thời tiết (VD: Mây rải rác)
        Text(
          weather.description.toUpperCase(),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 30),

        // 4. Các thông số chi tiết (Card nhỏ bên dưới)
        Card(
          color: Colors.white.withOpacity(0.2), // Hiệu ứng kính mờ
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildDataCreate('Gió', '${weather.windSpeed} m/s', Icons.air),
                _buildDataCreate('Độ ẩm', '${weather.humidity}%', Icons.water_drop),
                _buildDataCreate('Cảm giác', '${weather.feelsLike}°', Icons.thermostat),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Hàm tạo item nhỏ
  Widget _buildDataCreate(String title, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}