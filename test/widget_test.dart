import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yt_downloader/core/di/injection_container.dart';
import 'package:yt_downloader/features/downloader/data/models/downloaded_video.dart';
import 'package:yt_downloader/features/downloader/data/models/video_metadata.dart';
import 'package:yt_downloader/features/downloader/data/services/video_download_service.dart';
import 'package:yt_downloader/features/downloader/domain/repositories/video_downloader_repository.dart';
import 'package:yt_downloader/features/downloader/presentation/permissions/storage_permission_handler.dart';
import 'package:yt_downloader/main.dart';

void main() {
  setUp(() async {
    await getIt.reset();
    getIt.registerLazySingleton<VideoDownloaderRepository>(
      _FakeVideoDownloaderRepository.new,
    );
    getIt.registerLazySingleton<StoragePermissionHandler>(
      _FakeStoragePermissionHandler.new,
    );
  });

  tearDown(() async {
    await getIt.reset();
  });

  testWidgets('shows url input and download button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const YouTubeDownloaderApp());

    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Download'), findsOneWidget);
    expect(find.text('Convert to Audio'), findsOneWidget);
  });
}

class _FakeVideoDownloaderRepository implements VideoDownloaderRepository {
  @override
  Future<DownloadedVideo> downloadVideo({
    required String youtubeUrl,
    required bool convertToAudio,
    DownloadUpdateCallback? onUpdate,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<VideoMetadata> fetchMetadata(String youtubeUrl) {
    throw UnimplementedError();
  }

  @override
  void dispose() {}
}

class _FakeStoragePermissionHandler implements StoragePermissionHandler {
  @override
  Future<StoragePermissionResult> requestStoragePermission({
    required DownloadOutputType outputType,
  }) async {
    return StoragePermissionResult.granted;
  }
}
