import '../models/crate.dart';

abstract class CratesRepository {
  Future<(List<Crate>, bool)> getCrates({String query = '', int page = 1});
  Future<Crate> getCrateById(String id);
}
