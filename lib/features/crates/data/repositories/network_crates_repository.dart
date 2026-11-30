import '../../domain/models/crate.dart';
import '../../domain/repositories/crates_repository.dart';
import '../data_sources/network_crates_data_source.dart';
import '../mappers/crate_mapper.dart';

class NetworkCratesRepository implements CratesRepository {
  final NetworkCratesDataSource _dataSource;

  NetworkCratesRepository(this._dataSource);

  @override
  Future<List<Crate>> getCrates({String query = '', int page = 1}) async {
    final response = await _dataSource.searchCrates(query, page);
    return response.crates.map((dto) => dto.toDomain()).toList();
  }

  @override
  Future<Crate> getCrateById(String id) async {
    final dto = await _dataSource.getCrate(id);
    return dto.toDomain();
  }
}
