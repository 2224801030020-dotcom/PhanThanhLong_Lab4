import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  // Lấy key từ file .env
  static String apiKey = dotenv.env['OPENWEATHER_API_KEY'] ?? '';

  static const String currentWeather = '/weather';
  static const String forecast = '/forecast';

  static String buildUrl(String endpoint, Map<String, dynamic> params) {
    // Thêm key và đơn vị metric (độ C) vào tham số
    params['appid'] = apiKey;
    params['units'] = 'metric';

    final uri = Uri.parse('$baseUrl$endpoint').replace(queryParameters: params);
    return uri.toString();
  }
}