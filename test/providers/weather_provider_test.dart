import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/models/forecast_model.dart';
import 'package:weather_app/providers/weather_provider.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/services/location_service.dart';
import 'package:weather_app/services/storage_service.dart';

// Annotation này giúp tạo ra file Mock tự động
@GenerateMocks([WeatherService, LocationService, StorageService])
import 'weather_provider_test.mocks.dart';

void main() {
  late WeatherProvider provider;
  late MockWeatherService mockWeatherService;
  late MockLocationService mockLocationService;
  late MockStorageService mockStorageService;

  setUp(() {
    // Khởi tạo các mock
    mockWeatherService = MockWeatherService();
    mockLocationService = MockLocationService();
    mockStorageService = MockStorageService();

    // Tiêm các mock vào Provider thay vì service thật
    provider = WeatherProvider(

    );
  });

  group('WeatherProvider Test', () {
    final weatherMock = WeatherModel(
      cityName: 'London',
      temperature: 20,
      feelsLike: 18,
      humidity: 60,
      windSpeed: 5,
      description: 'cloudy',
      icon: '04d',
      dateTime: DateTime.now(),
    );

    test('searchWeather thành công sẽ cập nhật currentWeather và loading = false', () async {
      // 1. Arrange: Giả lập hành vi của Service
      // Khi gọi getCurrentWeatherByCity với 'London', hãy trả về weatherMock
      when(mockWeatherService.getCurrentWeatherByCity('London'))
          .thenAnswer((_) async => weatherMock);

      // Khi gọi getForecast, trả về list rỗng (cho đơn giản)
      when(mockWeatherService.getForecast('London'))
          .thenAnswer((_) async => <ForecastModel>[]);

      // 2. Act: Gọi hàm cần test
      await provider.searchWeather('London');

      // 3. Assert: Kiểm tra kết quả
      expect(provider.isLoading, false); // Loading phải tắt
      expect(provider.error, '');        // Không có lỗi
      expect(provider.currentWeather, weatherMock); // Dữ liệu phải khớp
      expect(provider.currentWeather?.cityName, 'London');
    });

    test('searchWeather thất bại sẽ cập nhật biến error', () async {
      // 1. Arrange: Giả lập Service bị lỗi
      when(mockWeatherService.getCurrentWeatherByCity('Unknown'))
          .thenThrow(Exception('City not found'));

      // 2. Act
      await provider.searchWeather('Unknown');

      // 3. Assert
      expect(provider.isLoading, false);
      expect(provider.currentWeather, null);
      expect(provider.error, contains('Không tìm thấy'));
    });
  });
}