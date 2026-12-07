import 'package:dio/dio.dart';
import '../../../../common/exceptions/load_exception.dart';
import '../api/crates_api.dart';
import '../dto/crate_dto.dart';

class NetworkCratesDataSource {
  final CratesApi _api;

  NetworkCratesDataSource(this._api);

  Future<CrateSearchResponseDto> searchCrates(String query, int page) {
    return _guard(() => _api.searchCrates(query, page));
  }

  Future<CrateDto> getCrate(String name) {
    return _guard(() => _api.getCrate(name));
  }

  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (e) {
      throw switch (e.type) {
        DioExceptionType.receiveTimeout => const TimeoutLoadException(),
        DioExceptionType.connectionTimeout => const TimeoutLoadException(),
        DioExceptionType.connectionError => const NoConnectionLoadException(),
        DioExceptionType.badResponse when e.response?.statusCode == 404 =>
          const NotFoundLoadException(),
        DioExceptionType.badResponse =>
          ServerLoadException(e.response?.statusCode),
        _ => const ServerLoadException(null),
      };
    }
  }
}
