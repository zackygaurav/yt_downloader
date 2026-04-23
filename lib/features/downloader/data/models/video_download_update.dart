enum VideoDownloadPhase {
  preparing,
  downloading,
  convertingToAudio,
  savingToGallery,
  savingToFiles,
  completed,
}

class VideoDownloadUpdate {
  const VideoDownloadUpdate.preparing()
    : phase = VideoDownloadPhase.preparing,
      progress = null;

  const VideoDownloadUpdate.downloading(this.progress)
    : phase = VideoDownloadPhase.downloading;

  const VideoDownloadUpdate.convertingToAudio()
    : phase = VideoDownloadPhase.convertingToAudio,
      progress = null;

  const VideoDownloadUpdate.savingToGallery()
    : phase = VideoDownloadPhase.savingToGallery,
      progress = null;

  const VideoDownloadUpdate.savingToFiles()
    : phase = VideoDownloadPhase.savingToFiles,
      progress = null;

  const VideoDownloadUpdate.completed()
    : phase = VideoDownloadPhase.completed,
      progress = null;

  final VideoDownloadPhase phase;
  final double? progress;
}
