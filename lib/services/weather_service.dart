import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/weather_model.dart';
import '../models/forecast_model.dart';

class WeatherService {
  // Lấy thời tiết hiện tại theo tên thành phố
  Future<WeatherModel> getCurrentWeatherByCity(String cityName) async {
    final url = ApiConfig.buildUrl(ApiConfig.currentWeather, {'q': cityName});
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load weather data');
    }
  }

  // Lấy thời tiết hiện tại theo tọa độ (GPS)
  Future<WeatherModel> getCurrentWeatherByCoordinates(double lat, double lon) async {
    final url = ApiConfig.buildUrl(ApiConfig.currentWeather, {
      'lat': lat.toString(),
      'lon': lon.toString()
    });
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load weather data');
    }
  }

  // Lấy dự báo 5 ngày
  Future<List<ForecastModel>> getForecast(String cityName) async {
    final url = ApiConfig.buildUrl(ApiConfig.forecast, {'q': cityName});
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      // API trả về danh sách 'list'
      return (data['list'] as List)
          .map((item) => ForecastModel.fromJson(item))
          .toList();
    } else {
      throw Exception('Failed to load forecast data');
    }
  }
}