import '../../../crates/domain/models/crate.dart';
import '../../../../common/platform/export_result.dart';

abstract class IFavoritesRepository {
  Future<List<Crate>> getFavorites();
  Future<void> saveFavorites(List<Crate> favorites);
  Future<ExportResult> export(List<String> crateIds);
}
