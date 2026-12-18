import '../../../../common/exceptions/load_exception.dart';
import '../../domain/models/crate.dart';
import '../../domain/repositories/crates_repository.dart';
import '../data_sources/network_crates_data_source.dart';
import '../local_data_source/local_crates_data_source.dart';
import '../mappers/crate_mapper.dart';

class NetworkCratesRepository implements CratesRepository {
  final NetworkCratesDataSource _network;
  final LocalCratesDataSource _local;
  NetworkCratesRepository(this._network, this._local);

  @override
  Future<(List<Crate>, bool)> getCrates(
      {String query = '', int page = 1}) async {
    try {
      final response = await _network.searchCrates(query, page);
      final crates = response.crates.map((dto) => dto.toDomain()).toList();
      if (page == 1) await _local.saveCrates(query, crates);
      return (crates, false);
    } on LoadException catch (e) {
      if (page == 1 &&
          (e is NoConnectionLoadException || e is TimeoutLoadException)) {
        final cached = await _local.getCrates(query);
        if (cached != null && cached.isNotEmpty) return (cached, true);
      }
      rethrow;
    }
  }

  @override
  Future<Crate> getCrateById(String id) async {
    final dto = await _network.getCrate(id);
    return dto.toDomain();
  }
}
