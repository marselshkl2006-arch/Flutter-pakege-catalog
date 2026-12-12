import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();
  static const _themeKey = 'theme_mode';
  static const _langKey = 'language';

  Future<void> saveTheme(String theme) => _prefs.setString(_themeKey, theme);
  Future<String?> getTheme() => _prefs.getString(_themeKey);

  Future<void> saveLanguage(String lang) => _prefs.setString(_langKey, lang);
  Future<String?> getLanguage() => _prefs.getString(_langKey);
}
