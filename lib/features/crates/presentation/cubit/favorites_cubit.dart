import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../common/platform/export_result.dart';
import '../../../../common/platform/file_export.dart';
import '../../domain/models/crate.dart';
import '../../data/local_data_source/local_crates_data_source.dart';

class FavoritesState {
  final List<Crate> favorites;
  const FavoritesState(this.favorites);
}

class FavoritesCubit extends Cubit<FavoritesState> {
  final LocalCratesDataSource _local;
  List<Crate> _allFavorites = [];

  FavoritesCubit(this._local) : super(const FavoritesState([])) {
    _load();
  }

  Future<void> _load() async {
    _allFavorites = await _local.getFavorites();
    emit(FavoritesState(List.from(_allFavorites)));
  }

  bool isFavorite(String id) => _allFavorites.any((c) => c.id == id);

  Future<void> toggleFavorite(Crate crate) async {
    if (isFavorite(crate.id)) {
      _allFavorites.removeWhere((c) => c.id == crate.id);
    } else {
      _allFavorites.add(crate);
    }
    await _local.saveFavorites(_allFavorites);
    emit(FavoritesState(List.from(_allFavorites)));
  }

  Future<ExportResult> export() async =>
      await exportFavorites(_allFavorites.map((c) => c.id).toList());
}
