import 'dart:io';

import 'package:permission_handler/permission_handler.dart';

enum DownloadOutputType { video, audio }

enum StoragePermissionResult { granted, denied, permanentlyDenied, restricted }

abstract interface class StoragePermissionHandler {
  Future<StoragePermissionResult> requestStoragePermission({
    required DownloadOutputType outputType,
  });
}

class PlatformStoragePermissionHandler implements StoragePermissionHandler {
  const PlatformStoragePermissionHandler();

  @override
  Future<StoragePermissionResult> requestStoragePermission({
    required DownloadOutputType outputType,
  }) async {
    if (Platform.isIOS) {
      if (outputType == DownloadOutputType.audio) {
        return StoragePermissionResult.granted;
      }

      final status = await Permission.photos.request();
      return _map(status);
    }

    if (Platform.isAndroid) {
      final mediaPermission = outputType == DownloadOutputType.audio
          ? Permission.audio
          : Permission.videos;

      final mediaStatus = await mediaPermission.request();
      if (mediaStatus.isGranted) {
        return StoragePermissionResult.granted;
      }

      final storageStatus = await Permission.storage.request();
      if (storageStatus.isGranted) {
        return StoragePermissionResult.granted;
      }

      if (mediaStatus.isPermanentlyDenied ||
          storageStatus.isPermanentlyDenied) {
        return StoragePermissionResult.permanentlyDenied;
      }

      if (mediaStatus.isRestricted || storageStatus.isRestricted) {
        return StoragePermissionResult.restricted;
      }

      return StoragePermissionResult.denied;
    }

    return StoragePermissionResult.granted;
  }

  StoragePermissionResult _map(PermissionStatus status) {
    if (status.isGranted || status.isLimited) {
      return StoragePermissionResult.granted;
    }

    if (status.isPermanentlyDenied) {
      return StoragePermissionResult.permanentlyDenied;
    }

    if (status.isRestricted) {
      return StoragePermissionResult.restricted;
    }

    return StoragePermissionResult.denied;
  }
}
