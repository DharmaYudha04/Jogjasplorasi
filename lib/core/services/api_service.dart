import 'package:dio/dio.dart';

class ApiService {
  ApiService._();
  static final instance = ApiService._();

  final Dio _dio = Dio(
    BaseOptions(connectTimeout: const Duration(seconds: 10), receiveTimeout: const Duration(seconds: 10)),
  );

  Future<Map<String, dynamic>> getJogjaWeather() async {
    try {
      final response = await _dio.get(
        'https://api.open-meteo.com/v1/forecast',
        queryParameters: {
          'latitude': -7.7956,
          'longitude': 110.3695,
          'current': 'temperature_2m,weather_code',
        },
      );
      return Map<String, dynamic>.from(response.data['current'] as Map);
    } catch (_) {
      return {'temperature_2m': 28, 'weather_code': 1};
    }
  }

  Future<Map<String, double>> getRates() async {
    try {
      final response = await _dio.get('https://open.er-api.com/v6/latest/IDR');
      final rates = Map<String, dynamic>.from(response.data['rates'] as Map);
      return {
        'IDR': 1,
        'USD': (rates['USD'] as num).toDouble(),
        'EUR': (rates['EUR'] as num).toDouble(),
      };
    } catch (_) {
      return {'IDR': 1, 'USD': 0.000061, 'EUR': 0.000056};
    }
  }
}
