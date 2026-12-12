import 'package:json_annotation/json_annotation.dart';

part 'crate_dto.g.dart';

@JsonSerializable()
class CrateDto {
  final String name;

  @JsonKey(name: 'max_version')
  final String version;

  final String? description;
  final int? downloads;

  const CrateDto({
    required this.name,
    required this.version,
    this.description,
    this.downloads,
  });

  factory CrateDto.fromJson(Map<String, dynamic> json) =>
      _$CrateDtoFromJson(json);
  Map<String, dynamic> toJson() => _$CrateDtoToJson(this);
}

@JsonSerializable()
class CrateSearchResponseDto {
  final List<CrateDto> crates;

  const CrateSearchResponseDto({required this.crates});

  factory CrateSearchResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CrateSearchResponseDtoFromJson(json);
  Map<String, dynamic> toJson() => _$CrateSearchResponseDtoToJson(this);
}
