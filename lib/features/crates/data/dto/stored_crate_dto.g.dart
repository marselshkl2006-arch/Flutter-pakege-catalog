// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_crate_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredCrateDto _$StoredCrateDtoFromJson(Map<String, dynamic> json) =>
    StoredCrateDto(
      id: json['id'] as String,
      version: json['version'] as String,
      description: json['description'] as String,
      downloads: (json['downloads'] as num).toInt(),
    );

Map<String, dynamic> _$StoredCrateDtoToJson(StoredCrateDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'version': instance.version,
      'description': instance.description,
      'downloads': instance.downloads,
    };
