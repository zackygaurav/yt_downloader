import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yt_downloader/features/downloader/data/models/video_metadata.dart';

part 'downloaded_video.freezed.dart';
part 'downloaded_video.g.dart';

@freezed
abstract class DownloadedVideo with _$DownloadedVideo {
  const factory DownloadedVideo({
    required String sourceUrl,
    required String filePath,
    required DateTime downloadedAt,
    required VideoMetadata metadata,
    @Default(false) bool convertedToAudio,
  }) = _DownloadedVideo;

  factory DownloadedVideo.fromJson(Map<String, dynamic> json) =>
      _$DownloadedVideoFromJson(json);
}
