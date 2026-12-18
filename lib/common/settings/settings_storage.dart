import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  static const _themeKey = 'theme_mode';
  static const _langKey = 'language';

  Future<void> saveTheme(String theme) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_themeKey, theme);
  }

  Future<String?> getTheme() async {
    final p = await SharedPreferences.getInstance();
    return p.getString(_themeKey);
  }

  Future<void> saveLanguage(String lang) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_langKey, lang);
  }

  Future<String?> getLanguage() async {
    final p = await SharedPreferences.getInstance();
    return p.getString(_langKey);
  }
}
