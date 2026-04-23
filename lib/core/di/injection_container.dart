import 'package:get_it/get_it.dart';
import 'package:yt_downloader/features/downloader/data/repositories/video_downloader_repository_impl.dart';
import 'package:yt_downloader/features/downloader/data/services/video_download_service.dart';
import 'package:yt_downloader/features/downloader/data/services/youtube_explode_video_download_service.dart';
import 'package:yt_downloader/features/downloader/domain/repositories/video_downloader_repository.dart';
import 'package:yt_downloader/features/downloader/presentation/permissions/storage_permission_handler.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  if (getIt.isRegistered<VideoDownloaderRepository>()) {
    return;
  }

  getIt.registerLazySingleton<VideoDownloadService>(
    YoutubeExplodeVideoDownloadService.new,
  );
  getIt.registerLazySingleton<VideoDownloaderRepository>(
    () => VideoDownloaderRepositoryImpl(service: getIt<VideoDownloadService>()),
  );
  getIt.registerLazySingleton<StoragePermissionHandler>(
    PlatformStoragePermissionHandler.new,
  );
}
