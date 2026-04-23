class VideoDownloadException implements Exception {
  const VideoDownloadException(this.message);

  final String message;

  @override
  String toString() => message;
}
