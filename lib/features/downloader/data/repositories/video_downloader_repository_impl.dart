import 'package:yt_downloader/features/downloader/data/models/downloaded_video.dart';
import 'package:yt_downloader/features/downloader/data/models/video_metadata.dart';
import 'package:yt_downloader/features/downloader/data/services/video_download_service.dart';
import 'package:yt_downloader/features/downloader/domain/repositories/video_downloader_repository.dart';

class VideoDownloaderRepositoryImpl implements VideoDownloaderRepository {
  VideoDownloaderRepositoryImpl({required VideoDownloadService service})
    : _service = service;

  final VideoDownloadService _service;

  @override
  Future<VideoMetadata> fetchMetadata(String youtubeUrl) {
    return _service.fetchMetadata(youtubeUrl);
  }

  @override
  Future<DownloadedVideo> downloadVideo({
    required String youtubeUrl,
    required bool convertToAudio,
    DownloadUpdateCallback? onUpdate,
  }) {
    return _service.downloadVideo(
      youtubeUrl: youtubeUrl,
      convertToAudio: convertToAudio,
      onUpdate: onUpdate,
    );
  }

  @override
  void dispose() {
    _service.dispose();
  }
}
