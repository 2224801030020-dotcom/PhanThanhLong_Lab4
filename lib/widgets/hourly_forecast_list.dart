import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import '../models/forecast_model.dart'; // Đảm bảo dòng này đúng đường dẫn

class HourlyForecastList extends StatelessWidget {
  // Chú ý: Tên biến là forecastList (phải khớp với bên HomeScreen gọi)
  final List<ForecastModel> forecastList;

  const HourlyForecastList({super.key, required this.forecastList});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Dự báo 3 giờ tới",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: forecastList.length,
            itemBuilder: (context, index) {
              final forecast = forecastList[index];
              return Container(
                width: 100,
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        DateFormat('HH:mm').format(forecast.dateTime), // Giờ
                        style: const TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      Text(
                        DateFormat('d/M').format(forecast.dateTime), // Ngày
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      const SizedBox(height: 5),
                      CachedNetworkImage(
                        imageUrl: 'https://openweathermap.org/img/wn/${forecast.icon}.png',
                        width: 50,
                        height: 50,
                        placeholder: (context, url) => const SizedBox(
                            width: 20, height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2)
                        ),
                        errorWidget: (context, url, error) => const Icon(Icons.error),
                      ),
                      Text(
                        '${forecast.temperature.toStringAsFixed(0)}°',
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}