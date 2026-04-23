import 'package:yt_downloader/features/downloader/data/models/downloaded_video.dart';
import 'package:yt_downloader/features/downloader/data/models/video_metadata.dart';
import 'package:yt_downloader/features/downloader/data/services/video_download_service.dart';

abstract interface class VideoDownloaderRepository {
  Future<VideoMetadata> fetchMetadata(String youtubeUrl);

  Future<DownloadedVideo> downloadVideo({
    required String youtubeUrl,
    required bool convertToAudio,
    DownloadUpdateCallback? onUpdate,
  });

  void dispose();
}
