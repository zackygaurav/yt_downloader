import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yt_downloader/features/downloader/data/models/video_download_update.dart';
import 'package:yt_downloader/features/downloader/domain/repositories/video_downloader_repository.dart';
import 'package:yt_downloader/features/downloader/domain/video_download_exception.dart';
import 'package:yt_downloader/features/downloader/presentation/permissions/storage_permission_handler.dart';

import '../../data/models/downloaded_video.dart';

part 'downloader_bloc.freezed.dart';
part 'downloader_event.dart';
part 'downloader_state.dart';

class DownloaderBloc extends Bloc<DownloaderEvent, DownloaderState> {
  DownloaderBloc({
    required VideoDownloaderRepository repository,
    required StoragePermissionHandler permissionHandler,
  }) : _repository = repository,
       _permissionHandler = permissionHandler,
       super(const DownloaderState()) {
    on<_UrlChanged>(_onUrlChanged);
    on<_ConvertToAudioChanged>(_onConvertToAudioChanged);
    on<_DownloadRequested>(_onDownloadRequested);
    on<_ResetRequested>(_onResetRequested);
  }

  final VideoDownloaderRepository _repository;
  final StoragePermissionHandler _permissionHandler;

  void _onUrlChanged(_UrlChanged event, Emitter<DownloaderState> emit) {
    final shouldResetStatus =
        state.status == DownloadStatus.failure ||
        state.status == DownloadStatus.permissionDenied;

    emit(
      state.copyWith(
        inputUrl: event.url,
        errorMessage: null,
        isPermissionPermanentlyDenied: false,
        status: shouldResetStatus ? DownloadStatus.idle : state.status,
      ),
    );
  }

  void _onConvertToAudioChanged(
    _ConvertToAudioChanged event,
    Emitter<DownloaderState> emit,
  ) {
    final shouldResetStatus =
        state.status == DownloadStatus.failure ||
        state.status == DownloadStatus.permissionDenied;

    emit(
      state.copyWith(
        convertToAudio: event.value,
        errorMessage: null,
        isPermissionPermanentlyDenied: false,
        status: shouldResetStatus ? DownloadStatus.idle : state.status,
      ),
    );
  }

  Future<void> _onDownloadRequested(
    _DownloadRequested event,
    Emitter<DownloaderState> emit,
  ) async {
    if (_isBusy(state.status)) {
      return;
    }

    final url = state.inputUrl.trim();
    if (!_isValidYoutubeUrl(url)) {
      emit(
        state.copyWith(
          status: DownloadStatus.failure,
          errorMessage: 'Please enter a valid YouTube URL.',
          progress: 0,
          isPermissionPermanentlyDenied: false,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: DownloadStatus.checkingPermission,
        progress: 0,
        errorMessage: null,
        downloadedVideo: null,
        isPermissionPermanentlyDenied: false,
      ),
    );

    final outputType = state.convertToAudio
        ? DownloadOutputType.audio
        : DownloadOutputType.video;
    final permissionResult = await _permissionHandler.requestStoragePermission(
      outputType: outputType,
    );

    if (permissionResult != StoragePermissionResult.granted) {
      final isPermanentlyDenied =
          permissionResult == StoragePermissionResult.permanentlyDenied;

      emit(
        state.copyWith(
          status: DownloadStatus.permissionDenied,
          progress: 0,
          isPermissionPermanentlyDenied: isPermanentlyDenied,
          errorMessage: _permissionErrorMessage(
            permissionResult,
            outputType: outputType,
          ),
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: DownloadStatus.downloading,
        progress: 0,
        errorMessage: null,
        downloadedVideo: null,
      ),
    );

    try {
      final downloadedVideo = await _repository.downloadVideo(
        youtubeUrl: url,
        convertToAudio: state.convertToAudio,
        onUpdate: (update) {
          if (emit.isDone) {
            return;
          }

          _handleDownloadUpdate(update, emit);
        },
      );

      if (emit.isDone) {
        return;
      }

      emit(
        state.copyWith(
          status: DownloadStatus.success,
          progress: 1,
          downloadedVideo: downloadedVideo,
          errorMessage: null,
        ),
      );
    } on VideoDownloadException catch (error) {
      emit(
        state.copyWith(
          status: DownloadStatus.failure,
          progress: 0,
          errorMessage: error.message,
          isPermissionPermanentlyDenied: false,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: DownloadStatus.failure,
          progress: 0,
          errorMessage: 'Something went wrong while processing the download.',
          isPermissionPermanentlyDenied: false,
        ),
      );
    }
  }

  void _handleDownloadUpdate(
    VideoDownloadUpdate update,
    Emitter<DownloaderState> emit,
  ) {
    switch (update.phase) {
      case VideoDownloadPhase.preparing:
        emit(state.copyWith(status: DownloadStatus.downloading, progress: 0));
        break;
      case VideoDownloadPhase.downloading:
        emit(
          state.copyWith(
            status: DownloadStatus.downloading,
            progress: (update.progress ?? 0).clamp(0, 1).toDouble(),
          ),
        );
        break;
      case VideoDownloadPhase.convertingToAudio:
        emit(
          state.copyWith(status: DownloadStatus.convertingToAudio, progress: 1),
        );
        break;
      case VideoDownloadPhase.savingToGallery:
        emit(
          state.copyWith(status: DownloadStatus.savingToGallery, progress: 1),
        );
        break;
      case VideoDownloadPhase.savingToFiles:
        emit(state.copyWith(status: DownloadStatus.savingToFiles, progress: 1));
        break;
      case VideoDownloadPhase.completed:
        break;
    }
  }

  void _onResetRequested(_ResetRequested event, Emitter<DownloaderState> emit) {
    emit(const DownloaderState());
  }

  bool _isBusy(DownloadStatus status) {
    return status == DownloadStatus.checkingPermission ||
        status == DownloadStatus.downloading ||
        status == DownloadStatus.convertingToAudio ||
        status == DownloadStatus.savingToGallery ||
        status == DownloadStatus.savingToFiles;
  }

  String _permissionErrorMessage(
    StoragePermissionResult result, {
    required DownloadOutputType outputType,
  }) {
    final itemLabel = outputType == DownloadOutputType.audio
        ? 'audio files'
        : 'videos';

    switch (result) {
      case StoragePermissionResult.denied:
        return 'Storage permission is required to save $itemLabel.';
      case StoragePermissionResult.permanentlyDenied:
        return 'Storage permission is permanently denied. Enable it from app settings.';
      case StoragePermissionResult.restricted:
        return 'Storage permission is restricted on this device.';
      case StoragePermissionResult.granted:
        return '';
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

  @override
  Future<void> close() {
    _repository.dispose();
    return super.close();
  }
}
