import 'package:flutter/material.dart';
import 'app.dart';
import 'common/network/dio_client.dart';

void main() {
  setupDio(); // <-- Включаем логирование
  runApp(const CratesCatalogApp());
}
