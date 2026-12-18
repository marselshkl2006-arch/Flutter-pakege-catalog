import 'package:json_annotation/json_annotation.dart';
import '../../domain/models/crate.dart';

part 'stored_crate_dto.g.dart';

@JsonSerializable()
class StoredCrateDto {
  final String id;
  final String version;
  final String description;
  final int downloads;

  const StoredCrateDto({
    required this.id,
    required this.version,
    required this.description,
    required this.downloads,
  });

  factory StoredCrateDto.fromJson(Map<String, dynamic> json) =>
      _$StoredCrateDtoFromJson(json);

  Map<String, dynamic> toJson() => _$StoredCrateDtoToJson(this);

  factory StoredCrateDto.fromDomain(Crate c) => StoredCrateDto(
        id: c.id,
        version: c.version,
        description: c.description,
        downloads: c.downloads,
      );

  Crate toDomain() => Crate(
        id: id,
        version: version,
        description: description,
        downloads: downloads,
      );
}
