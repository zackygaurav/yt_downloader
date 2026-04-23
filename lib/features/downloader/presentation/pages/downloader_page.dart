import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:yt_downloader/features/downloader/data/models/downloaded_video.dart';
import 'package:yt_downloader/features/downloader/presentation/bloc/downloader_bloc.dart';

class DownloaderPage extends StatelessWidget {
  const DownloaderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DownloaderBloc, DownloaderState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          (current.status == DownloadStatus.success ||
              current.status == DownloadStatus.failure ||
              current.status == DownloadStatus.permissionDenied),
      listener: (context, state) {
        final messenger = ScaffoldMessenger.of(context);
        messenger.clearSnackBars();

        if (state.status == DownloadStatus.success) {
          messenger.showSnackBar(
            SnackBar(
              content: Text(
                state.convertToAudio
                    ? 'Audio saved successfully.'
                    : 'Video saved to gallery successfully.',
              ),
            ),
          );
        }

        if ((state.status == DownloadStatus.failure ||
                state.status == DownloadStatus.permissionDenied) &&
            state.errorMessage != null) {
          messenger.showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        }
      },
      builder: (context, state) {
        final isBusy =
            state.status == DownloadStatus.checkingPermission ||
            state.status == DownloadStatus.downloading ||
            state.status == DownloadStatus.convertingToAudio ||
            state.status == DownloadStatus.savingToGallery ||
            state.status == DownloadStatus.savingToFiles;

        return Scaffold(
          appBar: AppBar(title: const Text('YouTube Downloader')),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    keyboardType: TextInputType.url,
                    onChanged: (value) {
                      context.read<DownloaderBloc>().add(
                        DownloaderEvent.urlChanged(value),
                      );
                    },
                    decoration: const InputDecoration(
                      labelText: 'Paste YouTube Video Link',
                      hintText: 'Paste YouTube Video Link',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: state.convertToAudio,
                    title: const Text('Convert to Audio'),
                    onChanged: isBusy
                        ? null
                        : (value) {
                            context.read<DownloaderBloc>().add(
                              DownloaderEvent.convertToAudioChanged(
                                value ?? false,
                              ),
                            );
                          },
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: isBusy
                        ? null
                        : () {
                            context.read<DownloaderBloc>().add(
                              const DownloaderEvent.downloadRequested(),
                            );
                          },
                    icon: isBusy
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.download_rounded),
                    label: Text(_buttonLabel(state.status)),
                  ),
                  const SizedBox(height: 20),
                  if (state.status == DownloadStatus.checkingPermission) ...[
                    const LinearProgressIndicator(),
                    const SizedBox(height: 8),
                    const Text('Checking storage permission...'),
                  ],
                  if (state.status == DownloadStatus.downloading) ...[
                    LinearProgressIndicator(value: state.progress),
                    const SizedBox(height: 8),
                    Text(
                      'Downloading: ${(state.progress * 100).toStringAsFixed(0)}%',
                    ),
                  ],
                  if (state.status == DownloadStatus.convertingToAudio) ...[
                    const LinearProgressIndicator(),
                    const SizedBox(height: 8),
                    const Text('Converting downloaded video to MP3...'),
                  ],
                  if (state.status == DownloadStatus.savingToGallery) ...[
                    const LinearProgressIndicator(),
                    const SizedBox(height: 8),
                    Text(
                      state.convertToAudio
                          ? 'Saving audio to gallery...'
                          : 'Saving video to gallery...',
                    ),
                  ],
                  if (state.status == DownloadStatus.savingToFiles) ...[
                    const LinearProgressIndicator(),
                    const SizedBox(height: 8),
                    const Text('Saving audio to Files app...'),
                  ],
                  if (state.downloadedVideo != null) ...[
                    const SizedBox(height: 20),
                    _DownloadedVideoCard(video: state.downloadedVideo!),
                  ],
                  if ((state.status == DownloadStatus.failure ||
                          state.status == DownloadStatus.permissionDenied) &&
                      state.errorMessage != null) ...[
                    const SizedBox(height: 20),
                    Text(
                      state.errorMessage!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                  if (state.status == DownloadStatus.permissionDenied &&
                      state.isPermissionPermanentlyDenied) ...[
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: openAppSettings,
                      child: const Text('Open App Settings'),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _buttonLabel(DownloadStatus status) {
    switch (status) {
      case DownloadStatus.checkingPermission:
        return 'Checking Permission...';
      case DownloadStatus.downloading:
        return 'Downloading...';
      case DownloadStatus.convertingToAudio:
        return 'Converting To MP3...';
      case DownloadStatus.savingToGallery:
        return 'Saving To Gallery...';
      case DownloadStatus.savingToFiles:
        return 'Saving To Files...';
      case DownloadStatus.idle:
      case DownloadStatus.success:
      case DownloadStatus.failure:
      case DownloadStatus.permissionDenied:
        return 'Download';
    }
  }
}

class _DownloadedVideoCard extends StatelessWidget {
  const _DownloadedVideoCard({required this.video});

  final DownloadedVideo video;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              video.convertedToAudio ? 'Saved Audio' : 'Saved Video',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(video.metadata.title),
            const SizedBox(height: 4),
            Text('By ${video.metadata.author}'),
            const SizedBox(height: 8),
            const Text(
              'Saved To',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            SelectableText(video.filePath),
          ],
        ),
      ),
    );
  }
}
