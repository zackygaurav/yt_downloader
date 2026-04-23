// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'downloaded_video.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DownloadedVideo _$DownloadedVideoFromJson(Map<String, dynamic> json) =>
    _DownloadedVideo(
      sourceUrl: json['sourceUrl'] as String,
      filePath: json['filePath'] as String,
      downloadedAt: DateTime.parse(json['downloadedAt'] as String),
      metadata: VideoMetadata.fromJson(
        json['metadata'] as Map<String, dynamic>,
      ),
      convertedToAudio: json['convertedToAudio'] as bool? ?? false,
    );

Map<String, dynamic> _$DownloadedVideoToJson(_DownloadedVideo instance) =>
    <String, dynamic>{
      'sourceUrl': instance.sourceUrl,
      'filePath': instance.filePath,
      'downloadedAt': instance.downloadedAt.toIso8601String(),
      'metadata': instance.metadata,
      'convertedToAudio': instance.convertedToAudio,
    };
