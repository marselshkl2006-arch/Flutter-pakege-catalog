// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crate_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CrateDto _$CrateDtoFromJson(Map<String, dynamic> json) => CrateDto(
      name: json['name'] as String,
      version: json['max_version'] as String,
      description: json['description'] as String?,
      downloads: (json['downloads'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CrateDtoToJson(CrateDto instance) => <String, dynamic>{
      'name': instance.name,
      'max_version': instance.version,
      'description': instance.description,
      'downloads': instance.downloads,
    };

CrateSearchResponseDto _$CrateSearchResponseDtoFromJson(
        Map<String, dynamic> json) =>
    CrateSearchResponseDto(
      crates: (json['crates'] as List<dynamic>)
          .map((e) => CrateDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CrateSearchResponseDtoToJson(
        CrateSearchResponseDto instance) =>
    <String, dynamic>{
      'crates': instance.crates,
    };
