import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../../l10n/l10n.dart';
import '../components/message_view.dart';

// Plays a video inside the app: play and pause, a seek bar and the elapsed time.
class VideoPlayerView extends StatefulWidget {
  final String url;
  final String? title;

  const VideoPlayerView({super.key, required this.url, this.title});

  @override
  State<VideoPlayerView> createState() => _VideoPlayerViewState();
}

class _VideoPlayerViewState extends State<VideoPlayerView> {
  late final VideoPlayerController _controller;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    // A malformed link shows the error message instead of throwing while the screen opens
    final uri = Uri.tryParse(widget.url);
    _failed = uri == null || !uri.hasScheme || uri.host.isEmpty;
    _controller = VideoPlayerController.networkUrl(uri ?? Uri())..addListener(_onChanged);
    if (_failed) return;
    _controller.initialize().then((_) {
      if (mounted) _controller.play();
    }).catchError((Object _) {
      if (mounted) setState(() => _failed = true);
    });
  }

  void _onChanged() {
    if (!mounted) return;
    if (_controller.value.hasError && !_failed) {
      setState(() => _failed = true);
    } else {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final value = _controller.value;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(widget.title ?? l10n.demonstrationVideoTitle),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: _failed
          ? Theme(
              data: ThemeData.dark(),
              child: MessageView(icon: Icons.videocam_off_outlined, title: l10n.demonstrationVideoError, message: l10n.fileLinkExpired),
            )
          : !value.isInitialized
              ? const Center(child: CircularProgressIndicator(color: Colors.white))
              : SafeArea(
                  child: Column(
                    children: [
                      Expanded(
                        child: Center(
                          child: GestureDetector(
                            onTap: _toggle,
                            child: AspectRatio(aspectRatio: value.aspectRatio, child: VideoPlayer(_controller)),
                          ),
                        ),
                      ),
                      VideoProgressIndicator(
                        _controller,
                        allowScrubbing: true,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                      Row(
                        children: [
                          const SizedBox(width: 8),
                          IconButton(
                            color: Colors.white,
                            iconSize: 36,
                            tooltip: value.isPlaying ? l10n.pauseVideo : l10n.playVideo,
                            icon: Icon(value.isPlaying ? Icons.pause_circle : Icons.play_circle),
                            onPressed: _toggle,
                          ),
                          Text(
                            '${_time(value.position)} / ${_time(value.duration)}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
    );
  }

  void _toggle() {
    final value = _controller.value;
    if (value.isPlaying) {
      _controller.pause();
    } else {
      // At the end, play starts again from the beginning
      if (value.position >= value.duration) _controller.seekTo(Duration.zero);
      _controller.play();
    }
  }
}

String _time(Duration d) {
  final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
  final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
  return d.inHours > 0 ? '${d.inHours}:$minutes:$seconds' : '$minutes:$seconds';
}
