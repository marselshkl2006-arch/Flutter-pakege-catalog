import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/models/crate.dart';
import '../dto/stored_crate_dto.dart';

class LocalCratesDataSource {
  static const _favoritesKey = 'favorites';

  String _cratesKey(String query) {
    final q = query.trim();
    return q.isEmpty ? 'cached_crates' : 'cached_crates_$q';
  }

  Future<void> saveCrates(String query, List<Crate> crates) async {
    final p = await SharedPreferences.getInstance();
    final dtos = crates.map(StoredCrateDto.fromDomain).toList();
    await p.setString(
        _cratesKey(query), jsonEncode(dtos.map((d) => d.toJson()).toList()));
  }

  Future<List<Crate>?> getCrates(String query) async {
    final p = await SharedPreferences.getInstance();
    final data = p.getString(_cratesKey(query));
    if (data == null) return null;
    try {
      final list = jsonDecode(data) as List;
      return list
          .map((j) =>
              StoredCrateDto.fromJson(j as Map<String, dynamic>).toDomain())
          .toList();
    } catch (_) {
      return null;
    }
  }

  Future<void> saveFavorites(List<Crate> crates) async {
    final p = await SharedPreferences.getInstance();
    final dtos = crates.map(StoredCrateDto.fromDomain).toList();
    await p.setString(
        _favoritesKey, jsonEncode(dtos.map((d) => d.toJson()).toList()));
  }

  Future<List<Crate>> getFavorites() async {
    final p = await SharedPreferences.getInstance();
    final data = p.getString(_favoritesKey);
    if (data == null) return [];
    try {
      final list = jsonDecode(data) as List;
      return list
          .map((j) =>
              StoredCrateDto.fromJson(j as Map<String, dynamic>).toDomain())
          .toList();
    } catch (_) {
      return [];
    }
  }
}
