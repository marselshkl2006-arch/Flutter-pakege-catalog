import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/models/crate.dart';

class LocalCratesDataSource {
  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();
  static const _cachedCratesKey = 'cached_crates';
  static const _favoritesKey = 'favorites';

  Future<void> saveCrates(List<Crate> crates) async {
    final jsonList = crates
        .map((c) => {
              'id': c.id,
              'version': c.version,
              'description': c.description,
              'downloads': c.downloads
            })
        .toList();
    await _prefs.setString(_cachedCratesKey, jsonEncode(jsonList));
  }

  Future<List<Crate>?> getCrates() async {
    final data = await _prefs.getString(_cachedCratesKey);
    if (data == null) return null;
    try {
      final jsonList = jsonDecode(data) as List;
      return jsonList
          .map((json) => Crate(
              id: json['id'],
              version: json['version'],
              description: json['description'],
              downloads: json['downloads']))
          .toList();
    } catch (e) {
      return null;
    }
  }

  Future<void> saveFavorites(List<Crate> crates) async {
    final jsonList = crates
        .map((c) => {
              'id': c.id,
              'version': c.version,
              'description': c.description,
              'downloads': c.downloads
            })
        .toList();
    await _prefs.setString(_favoritesKey, jsonEncode(jsonList));
  }

  Future<List<Crate>> getFavorites() async {
    final data = await _prefs.getString(_favoritesKey);
    if (data == null) return [];
    try {
      final jsonList = jsonDecode(data) as List;
      return jsonList
          .map((json) => Crate(
              id: json['id'],
              version: json['version'],
              description: json['description'],
              downloads: json['downloads']))
          .toList();
    } catch (e) {
      return [];
    }
  }
}
