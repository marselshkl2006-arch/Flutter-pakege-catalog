import 'package:flutter/material.dart';
import 'common/settings/settings_storage.dart';
import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = SettingsStorage();
  final initialTheme = await settings.getTheme() ?? 'system';
  final initialLang = await settings.getLanguage() ?? 'ru';

  runApp(CratesCatalogApp(
    initialTheme: initialTheme,
    initialLanguage: initialLang,
  ));
}
