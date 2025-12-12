import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../models/forecast_model.dart';
import '../services/weather_service.dart';
import '../services/location_service.dart';
import '../services/storage_service.dart';

class WeatherProvider extends ChangeNotifier {
  // Bỏ dấu gạch dưới (_) để biến thành public (hoặc giữ private nhưng gán qua constructor)
  final WeatherService weatherService;
  final LocationService locationService;
  final StorageService storageService;

  // Constructor thông minh:
  // - Nếu app chạy bình thường: Tự tạo mới Service (dùng ?? WeatherService())
  // - Nếu đang Test: Dùng Service giả được truyền vào
  WeatherProvider({
    WeatherService? weatherService,
    LocationService? locationService,
    StorageService? storageService,
  })  : weatherService = weatherService ?? WeatherService(),
        locationService = locationService ?? LocationService(),
        storageService = storageService ?? StorageService();

  WeatherModel? _currentWeather;
  List<ForecastModel> _forecast = [];
  bool _isLoading = false;
  String _error = '';

  WeatherModel? get currentWeather => _currentWeather;
  List<ForecastModel> get forecast => _forecast;
  bool get isLoading => _isLoading;
  String get error => _error;

  //Lấy thời tiết theo GPS
  Future<void> fetchWeatherByLocation() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {

      final position = await locationService.getCurrentLocation();
      _currentWeather = await weatherService.getCurrentWeatherByCoordinates(
          position.latitude,
          position.longitude
      );

      if (_currentWeather != null) {
        _forecast = await weatherService.getForecast(_currentWeather!.cityName);
        await storageService.saveWeatherData(_currentWeather!);
      }
    } catch (e) {
      _error = e.toString();
      final cached = await storageService.getCachedWeather();
      if (cached != null) _currentWeather = cached;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Tìm kiếm thành phố
  Future<void> searchWeather(String query) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {

      _currentWeather = await weatherService.getCurrentWeatherByCity(query);
      _forecast = await weatherService.getForecast(query);
    } catch (e) {
      _error = "Không tìm thấy thành phố: $query";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}