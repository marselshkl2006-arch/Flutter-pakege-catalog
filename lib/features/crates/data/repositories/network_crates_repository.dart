import '../../../../common/exceptions/load_exception.dart';
import '../../domain/models/crate.dart';
import '../../domain/repositories/crates_repository.dart';
import '../data_sources/network_crates_data_source.dart';
import '../mappers/crate_mapper.dart';

class NetworkCratesRepository implements CratesRepository {
  final NetworkCratesDataSource _network;
  NetworkCratesRepository(this._network);

  @override
  Future<(List<Crate>, bool)> getCrates({String query = '', int page = 1}) async {
    try {
      final response = await _network.searchCrates(query, page);
      final crates = response.crates.map((dto) => dto.toDomain()).toList();
      return (crates, false);
    } on LoadException {
      rethrow;
    }
  }

  @override
  Future<Crate> getCrateById(String id) async {
    final dto = await _network.getCrate(id);
    return dto.toDomain();
  }
}
