import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

final Dio dio = Dio(BaseOptions(
  baseUrl: 'https://crates.io/api/v1',
  connectTimeout: const Duration(seconds: 10),
  receiveTimeout: const Duration(seconds: 20),
  headers: {
    'User-Agent': 'MyFlutterCatalog/1.0 (student@example.com)',
  },
));

// Функция для настройки (вызовем ее в main.dart)
void setupDio() {
  if (kDebugMode) {
    dio.interceptors.add(LogInterceptor(responseBody: false));
  }
}
