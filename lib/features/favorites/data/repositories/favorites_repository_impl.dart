import '../../../../common/platform/export_result.dart';
import '../../../../common/platform/file_export.dart';
import '../../../crates/data/local_data_source/local_crates_data_source.dart';
import '../../../crates/domain/models/crate.dart';
import '../../domain/repositories/favorites_repository.dart';

class FavoritesRepositoryImpl implements IFavoritesRepository {
  final LocalCratesDataSource _local;
  FavoritesRepositoryImpl(this._local);

  @override
  Future<List<Crate>> getFavorites() => _local.getFavorites();

  @override
  Future<void> saveFavorites(List<Crate> favorites) =>
      _local.saveFavorites(favorites);

  @override
  Future<ExportResult> export(List<String> crateIds) =>
      exportFavorites(crateIds);
}
