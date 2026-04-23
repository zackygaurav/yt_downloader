import 'package:flutter_test/flutter_test.dart';
import 'package:yt_downloader/core/di/injection_container.dart';
import 'package:yt_downloader/features/downloader/data/services/video_download_service.dart';
import 'package:yt_downloader/features/downloader/domain/repositories/video_downloader_repository.dart';
import 'package:yt_downloader/features/downloader/presentation/permissions/storage_permission_handler.dart';

void main() {
  tearDown(() async {
    await getIt.reset();
  });

  test('configureDependencies registers downloader dependencies', () async {
    await configureDependencies();

    expect(getIt.isRegistered<VideoDownloadService>(), isTrue);
    expect(getIt.isRegistered<VideoDownloaderRepository>(), isTrue);
    expect(getIt.isRegistered<StoragePermissionHandler>(), isTrue);
  });
}
