part of 'downloader_bloc.dart';

@freezed
abstract class DownloaderEvent with _$DownloaderEvent {
  const factory DownloaderEvent.urlChanged(String url) = _UrlChanged;
  const factory DownloaderEvent.convertToAudioChanged(bool value) =
      _ConvertToAudioChanged;

  const factory DownloaderEvent.downloadRequested() = _DownloadRequested;

  const factory DownloaderEvent.resetRequested() = _ResetRequested;
}
