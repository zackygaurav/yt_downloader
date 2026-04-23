// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_metadata.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoMetadata _$VideoMetadataFromJson(Map<String, dynamic> json) =>
    _VideoMetadata(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
      durationInSeconds: (json['durationInSeconds'] as num?)?.toInt(),
      thumbnailUrl: json['thumbnailUrl'] as String,
    );

Map<String, dynamic> _$VideoMetadataToJson(_VideoMetadata instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'author': instance.author,
      'durationInSeconds': instance.durationInSeconds,
      'thumbnailUrl': instance.thumbnailUrl,
    };
