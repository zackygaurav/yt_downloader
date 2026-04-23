import 'dart:io';

import 'package:gal/gal.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

enum GalleryPermissionResult { granted, denied, permanentlyDenied, restricted }

enum YoutubeDownloadPhase {
  checkingPermission,
  preparing,
  downloading,
  savingToGallery,
  completed,
}

class YoutubeDownloadProgress {
  const YoutubeDownloadProgress({required this.phase, this.progress});

  final YoutubeDownloadPhase phase;
  final double? progress;
}

class YoutubeDownloadResult {
  const YoutubeDownloadResult({
    required this.sourceUrl,
    required this.savedLocation,
    required this.videoId,
    required this.title,
    required this.author,
    required this.thumbnailUrl,
    required this.downloadedAt,
    this.duration,
  });

  final String sourceUrl;
  final String savedLocation;
  final String videoId;
  final String title;
  final String author;
  final String thumbnailUrl;
  final DateTime downloadedAt;
  final Duration? duration;
}

class YoutubeDownloadException implements Exception {
  const YoutubeDownloadException(this.message);

  final String message;

  @override
  String toString() => message;
}

class PortableYoutubeDownloaderService {
  PortableYoutubeDownloaderService() : _youtube = YoutubeExplode();

  final YoutubeExplode _youtube;

  Future<GalleryPermissionResult> requestGalleryPermission() async {
    if (Platform.isIOS) {
      final status = await Permission.photos.request();
      return _mapPermission(status);
    }

    if (Platform.isAndroid) {
      final videoStatus = await Permission.videos.request();
      if (videoStatus.isGranted) {
        return GalleryPermissionResult.granted;
      }

      final storageStatus = await Permission.storage.request();
      if (storageStatus.isGranted) {
        return GalleryPermissionResult.granted;
      }

      if (videoStatus.isPermanentlyDenied ||
          storageStatus.isPermanentlyDenied) {
        return GalleryPermissionResult.permanentlyDenied;
      }

      if (videoStatus.isRestricted || storageStatus.isRestricted) {
        return GalleryPermissionResult.restricted;
      }

      return GalleryPermissionResult.denied;
    }

    return GalleryPermissionResult.granted;
  }

  Future<bool> openPermissionSettings() {
    return openAppSettings();
  }

  Future<YoutubeDownloadResult> downloadVideoToGallery({
    required String youtubeUrl,
    String albumName = 'YouTube Downloader',
    bool requestPermissionBeforeDownload = true,
    void Function(YoutubeDownloadProgress update)? onProgress,
  }) async {
    if (!_isValidYoutubeUrl(youtubeUrl)) {
      throw const YoutubeDownloadException('Please enter a valid YouTube URL.');
    }

    if (requestPermissionBeforeDownload) {
      onProgress?.call(
        const YoutubeDownloadProgress(
          phase: YoutubeDownloadPhase.checkingPermission,
        ),
      );

      final permissionResult = await requestGalleryPermission();
      if (permissionResult != GalleryPermissionResult.granted) {
        throw YoutubeDownloadException(
          _permissionErrorMessage(permissionResult),
        );
      }
    }

    IOSink? sink;
    File? tempFile;

    try {
      onProgress?.call(
        const YoutubeDownloadProgress(phase: YoutubeDownloadPhase.preparing),
      );

      final video = await _youtube.videos.get(youtubeUrl);
      final manifest = await _youtube.videos.streamsClient.getManifest(
        video.id,
      );
      final streamInfo = manifest.muxed.withHighestBitrate();

      final tempDirectory = await _resolveWorkingDirectory();
      final fileName = _buildFileName(
        title: video.title,
        videoId: video.id.value,
        extension: streamInfo.container.name,
      );
      final tempFilePath = path.join(tempDirectory.path, fileName);

      tempFile = File(tempFilePath);
      sink = tempFile.openWrite();

      final stream = _youtube.videos.streamsClient.get(streamInfo);
      final totalBytes = streamInfo.size.totalBytes;
      var downloadedBytes = 0;

      await for (final chunk in stream) {
        sink.add(chunk);
        downloadedBytes += chunk.length;

        if (totalBytes > 0) {
          onProgress?.call(
            YoutubeDownloadProgress(
              phase: YoutubeDownloadPhase.downloading,
              progress: (downloadedBytes / totalBytes).clamp(0, 1).toDouble(),
            ),
          );
        }
      }

      await sink.flush();
      await sink.close();
      sink = null;

      onProgress?.call(
        const YoutubeDownloadProgress(
          phase: YoutubeDownloadPhase.savingToGallery,
        ),
      );

      await Gal.putVideo(tempFilePath, album: albumName);

      onProgress?.call(
        const YoutubeDownloadProgress(phase: YoutubeDownloadPhase.completed),
      );

      return YoutubeDownloadResult(
        sourceUrl: youtubeUrl,
        savedLocation: 'Gallery/$albumName/$fileName',
        videoId: video.id.value,
        title: video.title,
        author: video.author,
        thumbnailUrl: video.thumbnails.highResUrl,
        downloadedAt: DateTime.now(),
        duration: video.duration,
      );
    } on YoutubeDownloadException {
      rethrow;
    } on GalException catch (error) {
      throw YoutubeDownloadException(_gallerySaveErrorMessage(error.type));
    } catch (_) {
      throw const YoutubeDownloadException('Failed to download video.');
    } finally {
      await sink?.close();

      final file = tempFile;
      if (file != null && await file.exists()) {
        await file.delete();
      }
    }
  }

  void dispose() {
    _youtube.close();
  }

  Future<Directory> _resolveWorkingDirectory() async {
    final baseDirectory = await getTemporaryDirectory();
    final workingDirectory = Directory(
      path.join(baseDirectory.path, 'youtube_downloader_temp'),
    );

    if (!await workingDirectory.exists()) {
      await workingDirectory.create(recursive: true);
    }

    return workingDirectory;
  }

  GalleryPermissionResult _mapPermission(PermissionStatus status) {
    if (status.isGranted || status.isLimited) {
      return GalleryPermissionResult.granted;
    }

    if (status.isPermanentlyDenied) {
      return GalleryPermissionResult.permanentlyDenied;
    }

    if (status.isRestricted) {
      return GalleryPermissionResult.restricted;
    }

    return GalleryPermissionResult.denied;
  }

  String _permissionErrorMessage(GalleryPermissionResult result) {
    switch (result) {
      case GalleryPermissionResult.granted:
        return 'Permission granted.';
      case GalleryPermissionResult.denied:
        return 'Gallery permission is required to save videos.';
      case GalleryPermissionResult.permanentlyDenied:
        return 'Gallery permission is permanently denied. Enable it from app settings.';
      case GalleryPermissionResult.restricted:
        return 'Gallery permission is restricted on this device.';
    }
  }

  String _gallerySaveErrorMessage(GalExceptionType type) {
    switch (type) {
      case GalExceptionType.accessDenied:
        return 'Gallery access was denied while saving the video.';
      case GalExceptionType.notEnoughSpace:
        return 'Not enough storage space to save the video.';
      case GalExceptionType.notSupportedFormat:
        return 'The downloaded video format is not supported by the gallery.';
      case GalExceptionType.unexpected:
        return 'Failed to save the video to gallery.';
    }
  }

  bool _isValidYoutubeUrl(String value) {
    final uri = Uri.tryParse(value);
    if (uri == null || !uri.hasAbsolutePath) {
      return false;
    }

    final host = uri.host.toLowerCase();
    return host.contains('youtube.com') || host.contains('youtu.be');
  }

  String _buildFileName({
    required String title,
    required String videoId,
    required String extension,
  }) {
    final sanitizedTitle = title
        .replaceAll(RegExp(r'[\\/:*?"<>|]'), '_')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    final safeTitle = sanitizedTitle.isEmpty ? 'youtube_video' : sanitizedTitle;
    return '$safeTitle-$videoId.$extension';
  }
}
