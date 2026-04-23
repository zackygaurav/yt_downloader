import 'dart:async';
import 'dart:io';

import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:flutter_media_store/flutter_media_store.dart';
import 'package:gal/gal.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';
import 'package:yt_downloader/features/downloader/data/models/downloaded_video.dart';
import 'package:yt_downloader/features/downloader/data/models/video_download_update.dart';
import 'package:yt_downloader/features/downloader/data/models/video_metadata.dart';
import 'package:yt_downloader/features/downloader/data/services/video_download_service.dart';
import 'package:yt_downloader/features/downloader/domain/video_download_exception.dart';

class YoutubeExplodeVideoDownloadService implements VideoDownloadService {
  YoutubeExplodeVideoDownloadService()
    : _youtube = YoutubeExplode(),
      _mediaStore = FlutterMediaStore();

  static const String _galleryAlbumName = 'YouTube Downloader';
  static const String _audioFolderName = 'YouTube Downloader Audio';

  final YoutubeExplode _youtube;
  final FlutterMediaStore _mediaStore;

  @override
  Future<VideoMetadata> fetchMetadata(String youtubeUrl) async {
    try {
      final video = await _youtube.videos.get(youtubeUrl);
      return _mapToMetadata(video);
    } catch (_) {
      throw const VideoDownloadException('Unable to fetch video metadata.');
    }
  }

  @override
  Future<DownloadedVideo> downloadVideo({
    required String youtubeUrl,
    required bool convertToAudio,
    DownloadUpdateCallback? onUpdate,
  }) async {
    IOSink? sink;
    File? tempVideoFile;
    File? tempAudioFile;

    try {
      onUpdate?.call(const VideoDownloadUpdate.preparing());

      final video = await _youtube.videos.get(youtubeUrl);
      final manifest = await _youtube.videos.streamsClient.getManifest(
        video.id,
      );
      final streamInfo = manifest.muxed.withHighestBitrate();

      final directory = await _resolveWorkingDirectory();
      final videoFileName = _buildFileName(
        title: video.title,
        videoId: video.id.value,
        extension: streamInfo.container.name,
      );
      final videoFilePath = path.join(directory.path, videoFileName);

      tempVideoFile = File(videoFilePath);
      sink = tempVideoFile.openWrite();

      final stream = _youtube.videos.streamsClient.get(streamInfo);
      final totalBytes = streamInfo.size.totalBytes;
      var downloadedBytes = 0;

      await for (final chunk in stream) {
        sink.add(chunk);
        downloadedBytes += chunk.length;

        if (totalBytes > 0) {
          final progress = downloadedBytes / totalBytes;
          onUpdate?.call(
            VideoDownloadUpdate.downloading(progress.clamp(0, 1).toDouble()),
          );
        }
      }

      await sink.flush();
      await sink.close();
      sink = null;

      if (!convertToAudio) {
        onUpdate?.call(const VideoDownloadUpdate.savingToGallery());
        await _saveVideoToGallery(videoFilePath);
        onUpdate?.call(const VideoDownloadUpdate.completed());

        return DownloadedVideo(
          sourceUrl: youtubeUrl,
          filePath: 'Gallery/$_galleryAlbumName/$videoFileName',
          downloadedAt: DateTime.now(),
          metadata: _mapToMetadata(video),
        );
      }

      final audioSavePath = await _convertVideoToMp3AndStore(
        videoFilePath: videoFilePath,
        title: video.title,
        videoId: video.id.value,
        onUpdate: onUpdate,
        onAudioFileCreated: (file) {
          tempAudioFile = file;
        },
      );
      onUpdate?.call(const VideoDownloadUpdate.completed());

      return DownloadedVideo(
        sourceUrl: youtubeUrl,
        filePath: audioSavePath,
        downloadedAt: DateTime.now(),
        metadata: _mapToMetadata(video),
        convertedToAudio: true,
      );
    } on VideoDownloadException {
      rethrow;
    } catch (_) {
      throw const VideoDownloadException('Failed to process the download.');
    } finally {
      await sink?.close();
      await _deleteIfExists(tempVideoFile);
      await _deleteIfExists(tempAudioFile);
    }
  }

  Future<void> _saveVideoToGallery(String filePath) async {
    try {
      await Gal.putVideo(filePath, album: _galleryAlbumName);
    } catch (_) {
      throw const VideoDownloadException('Failed to save video to gallery.');
    }
  }

  Future<String> _convertVideoToMp3AndStore({
    required String videoFilePath,
    required String title,
    required String videoId,
    required DownloadUpdateCallback? onUpdate,
    required void Function(File file) onAudioFileCreated,
  }) async {
    onUpdate?.call(const VideoDownloadUpdate.convertingToAudio());

    final audioFileName = _buildFileName(
      title: title,
      videoId: videoId,
      extension: 'mp3',
    );
    final audioFilePath = path.join(path.dirname(videoFilePath), audioFileName);

    final session = await FFmpegKit.execute(
      '-y -i "${_escapePath(videoFilePath)}" -vn -ar 44100 -ac 2 -b:a 192k "${_escapePath(audioFilePath)}"',
    );
    final returnCode = await session.getReturnCode();

    if (!ReturnCode.isSuccess(returnCode)) {
      throw const VideoDownloadException('Failed to convert video to MP3.');
    }

    final audioFile = File(audioFilePath);
    if (!await audioFile.exists()) {
      throw const VideoDownloadException('Converted MP3 file was not created.');
    }

    onAudioFileCreated(audioFile);

    if (Platform.isIOS) {
      onUpdate?.call(const VideoDownloadUpdate.savingToFiles());
      return _saveAudioToFilesApp(audioFilePath, audioFileName);
    }

    onUpdate?.call(const VideoDownloadUpdate.savingToGallery());
    return _saveAudioToAndroidStorage(audioFilePath, audioFileName);
  }

  Future<String> _saveAudioToFilesApp(
    String audioFilePath,
    String audioFileName,
  ) async {
    try {
      final documentsDirectory = await getApplicationDocumentsDirectory();
      final outputDirectory = Directory(
        path.join(documentsDirectory.path, _audioFolderName),
      );

      if (!await outputDirectory.exists()) {
        await outputDirectory.create(recursive: true);
      }

      final outputPath = path.join(outputDirectory.path, audioFileName);
      await File(audioFilePath).copy(outputPath);

      return outputPath;
    } catch (_) {
      throw const VideoDownloadException(
        'Failed to save audio to the Files app.',
      );
    }
  }

  Future<String> _saveAudioToAndroidStorage(
    String audioFilePath,
    String audioFileName,
  ) async {
    final completer = Completer<String>();

    try {
      final bytes = await File(audioFilePath).readAsBytes();
      await _mediaStore.saveFile(
        fileData: bytes,
        rootFolderName: 'Music',
        folderName: _audioFolderName,
        fileName: audioFileName,
        mimeType: 'audio/mpeg',
        onSuccess: (String uri, String filePath) {
          if (!completer.isCompleted) {
            completer.complete(
              filePath.isNotEmpty
                  ? filePath
                  : 'Music/$_audioFolderName/$audioFileName',
            );
          }
        },
        onError: (String message) {
          if (!completer.isCompleted) {
            completer.completeError(
              const VideoDownloadException(
                'Failed to save audio to device storage.',
              ),
            );
          }
        },
      );

      return completer.future;
    } catch (_) {
      throw const VideoDownloadException(
        'Failed to save audio to device storage.',
      );
    }
  }

  VideoMetadata _mapToMetadata(Video video) {
    return VideoMetadata(
      id: video.id.value,
      title: video.title,
      author: video.author,
      durationInSeconds: video.duration?.inSeconds,
      thumbnailUrl: video.thumbnails.highResUrl,
    );
  }

  Future<Directory> _resolveWorkingDirectory() async {
    final baseDir = await getTemporaryDirectory();
    final downloadDir = Directory(path.join(baseDir.path, 'YouTubeDownloads'));

    if (!await downloadDir.exists()) {
      await downloadDir.create(recursive: true);
    }

    return downloadDir;
  }

  String _buildFileName({
    required String title,
    required String videoId,
    required String extension,
  }) {
    final sanitizedTitle = title
        .replaceAll(RegExp('[\\\\/:*?"<>|\']'), '_')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    final safeTitle = sanitizedTitle.isEmpty ? 'youtube_video' : sanitizedTitle;
    return '$safeTitle-$videoId.$extension';
  }

  String _escapePath(String input) {
    return input.replaceAll('"', r'\"');
  }

  Future<void> _deleteIfExists(File? file) async {
    if (file != null && await file.exists()) {
      await file.delete();
    }
  }

  @override
  void dispose() {
    _youtube.close();
  }
}
