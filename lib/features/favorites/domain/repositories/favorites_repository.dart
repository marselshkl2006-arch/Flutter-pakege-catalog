import '../../../crates/domain/models/crate.dart';
import '../../../../common/platform/export_result.dart';

abstract interface class IFavoritesRepository {
  Future<List<Crate>> getAll();
  Future<void> saveAll(List<Crate> favorites);
  Future<ExportResult> export(List<Crate> items);
}
