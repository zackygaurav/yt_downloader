import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_metadata.freezed.dart';
part 'video_metadata.g.dart';

@freezed
abstract class VideoMetadata with _$VideoMetadata {
  const factory VideoMetadata({
    required String id,
    required String title,
    required String author,
    int? durationInSeconds,
    required String thumbnailUrl,
  }) = _VideoMetadata;

  factory VideoMetadata.fromJson(Map<String, dynamic> json) =>
      _$VideoMetadataFromJson(json);
}
