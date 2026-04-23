import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yt_downloader/core/di/injection_container.dart';
import 'package:yt_downloader/features/downloader/domain/repositories/video_downloader_repository.dart';
import 'package:yt_downloader/features/downloader/presentation/bloc/downloader_bloc.dart';
import 'package:yt_downloader/features/downloader/presentation/pages/downloader_page.dart';
import 'package:yt_downloader/features/downloader/presentation/permissions/storage_permission_handler.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();

  runApp(const YouTubeDownloaderApp());
}

class YouTubeDownloaderApp extends StatelessWidget {
  const YouTubeDownloaderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<VideoDownloaderRepository>.value(
      value: getIt<VideoDownloaderRepository>(),
      child: BlocProvider(
        create: (context) => DownloaderBloc(
          repository: getIt<VideoDownloaderRepository>(),
          permissionHandler: getIt<StoragePermissionHandler>(),
        ),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'YouTube Downloader',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
            useMaterial3: true,
          ),
          home: const DownloaderPage(),
        ),
      ),
    );
  }
}
