import 'package:yt_downloader/features/downloader/data/models/downloaded_video.dart';
import 'package:yt_downloader/features/downloader/data/models/video_download_update.dart';
import 'package:yt_downloader/features/downloader/data/models/video_metadata.dart';

typedef DownloadUpdateCallback = void Function(VideoDownloadUpdate update);

abstract interface class VideoDownloadService {
  Future<VideoMetadata> fetchMetadata(String youtubeUrl);

  Future<DownloadedVideo> downloadVideo({
    required String youtubeUrl,
    required bool convertToAudio,
    DownloadUpdateCallback? onUpdate,
  });

  void dispose();
}
