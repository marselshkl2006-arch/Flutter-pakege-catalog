import '../../domain/models/crate.dart';
import '../dto/crate_dto.dart';

extension CrateDtoMapper on CrateDto {
  Crate toDomain() {
    return Crate(
      id: name,
      version: version,
      description: description ?? 'Нет описания',
      downloads: downloads ?? 0,
    );
  }
}
