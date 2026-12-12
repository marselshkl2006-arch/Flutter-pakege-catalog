import 'package:flutter/material.dart';
import 'app.dart';
import 'common/network/dio_client.dart';
import 'common/settings/settings_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupDio();

  final settings = SettingsStorage();
  final initialTheme = await settings.getTheme() ?? 'system';
  final initialLang = await settings.getLanguage() ?? 'ru';

  runApp(CratesCatalogApp(
    initialTheme: initialTheme,
    initialLanguage: initialLang,
  ));
}
