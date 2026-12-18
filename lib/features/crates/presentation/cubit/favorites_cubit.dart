import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../common/platform/export_result.dart';
import '../../../favorites/domain/repositories/favorites_repository.dart';
import '../../domain/models/crate.dart';

class FavoritesState {
  final List<Crate> favorites;
  const FavoritesState(this.favorites);
}

class FavoritesCubit extends Cubit<FavoritesState> {
  final IFavoritesRepository _repo;
  List<Crate> _allFavorites = [];

  FavoritesCubit(this._repo) : super(const FavoritesState([])) {
    _load();
  }

  Future<void> _load() async {
    _allFavorites = await _repo.getFavorites();
    emit(FavoritesState(List.from(_allFavorites)));
  }

  bool isFavorite(String id) => _allFavorites.any((c) => c.id == id);

  Future<void> toggleFavorite(Crate crate) async {
    if (isFavorite(crate.id)) {
      _allFavorites.removeWhere((c) => c.id == crate.id);
    } else {
      _allFavorites.add(crate);
    }
    await _repo.saveFavorites(_allFavorites);
    emit(FavoritesState(List.from(_allFavorites)));
  }

  Future<ExportResult> export() =>
      _repo.export(_allFavorites.map((c) => c.id).toList());
}
