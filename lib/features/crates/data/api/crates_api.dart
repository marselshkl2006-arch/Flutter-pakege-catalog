import 'package:dio/dio.dart';
import '../dto/crate_dto.dart';

final class CratesApi {
  const CratesApi(this._dio);
  final Dio _dio;

  Future<CrateSearchResponseDto> searchCrates(String query, int page) async {
    final r = await _dio.get<Map<String, dynamic>>(
      '/crates',
      queryParameters: {
        'q': query, 
        'per_page': 20,
        'page': page,
      },
    );
    return CrateSearchResponseDto.fromJson(r.data!);
  }

  Future<CrateDto> getCrate(String name) async {
    final r = await _dio.get<Map<String, dynamic>>('/crates/$name');
    return CrateDto.fromJson(r.data!['crate']);
  }
}
