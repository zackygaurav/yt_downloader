part of 'downloader_bloc.dart';

enum DownloadStatus {
  idle,
  checkingPermission,
  downloading,
  convertingToAudio,
  savingToGallery,
  savingToFiles,
  success,
  failure,
  permissionDenied,
}

@freezed
abstract class DownloaderState with _$DownloaderState {
  const factory DownloaderState({
    @Default('') String inputUrl,
    @Default(false) bool convertToAudio,
    @Default(DownloadStatus.idle) DownloadStatus status,
    @Default(0) double progress,
    DownloadedVideo? downloadedVideo,
    @Default(false) bool isPermissionPermanentlyDenied,
    String? errorMessage,
  }) = _DownloaderState;
}
