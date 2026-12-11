

import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoPlayerSection extends StatefulWidget {
  final String link;
  final bool isDark;

  const VideoPlayerSection({
    required this.link,
    required this.isDark,
  });

  @override
  State<VideoPlayerSection> createState() => VideoPlayerSectionState();
}

class VideoPlayerSectionState extends State<VideoPlayerSection> {
  YoutubePlayerController? _controller;
  bool _isPlayerInitialized = false;
  bool _isPlayerReady = false;

  void _initializePlayer() {
    final videoID = YoutubePlayer.convertUrlToId(widget.link);
    if (videoID == null || videoID.isEmpty) return;

    _controller = YoutubePlayerController(
      initialVideoId: videoID,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        disableDragSeek: false,
        loop: false,
        isLive: false,
        forceHD: false,
        enableCaption: true,
      ),
    )..addListener(() {
      if (_controller != null &&
          _controller!.value.isReady &&
          !_isPlayerReady &&
          mounted) {
        setState(() => _isPlayerReady = true);
      }
    });
    setState(() => _isPlayerInitialized = true);
  }

  @override
  void dispose() {
    if (_controller != null) {
      if (_controller!.value.isReady && _controller!.value.isPlaying) {
        _controller!.pause();
      }
      _controller!.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final videoID = YoutubePlayer.convertUrlToId(widget.link);
    final thumbnailUrl = videoID != null
        ? 'https://img.youtube.com/vi/$videoID/hqdefault.jpg'
        : null;

    return AspectRatio(
      aspectRatio: 16 / 9,
      child: _isPlayerInitialized && _controller != null
          ? Stack(
        fit: StackFit.expand,
        children: [
          YoutubePlayer(
            controller: _controller!,
            showVideoProgressIndicator: true,
            progressIndicatorColor: Colors.amber,
            progressColors: const ProgressBarColors(
              playedColor: Colors.amber,
              handleColor: Colors.amberAccent,
            ),
            bottomActions: [
              const SizedBox(width: 14.0),
              CurrentPosition(),
              const SizedBox(width: 8.0),
              ProgressBar(isExpanded: true),
              RemainingDuration(),
              const PlaybackSpeedButton(),
            ],
            onReady: () {
              if (!_isPlayerReady && mounted) {
                setState(() => _isPlayerReady = true);
              }
            },
          ),
          if (!_isPlayerReady)
            Positioned.fill(
              child: Container(
                color: widget.isDark ? Colors.black26 : Colors.grey[200],
                child: Center(
                  child: Skeletonizer(
                    enabled: true,
                    child: Icon(
                      Icons.play_circle_outline,
                      size: 64,
                      color: widget.isDark
                          ? Colors.white70
                          : Colors.black54,
                    ),
                  ),
                ),
              ),
            ),
        ],
      )
          : GestureDetector(
        onTap: _initializePlayer,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (thumbnailUrl != null)
              Image.network(
                thumbnailUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: widget.isDark ? Colors.black26 : Colors.grey[300],
                  child: const Icon(Icons.movie, size: 48),
                ),
              )
            else
              Container(
                color: widget.isDark ? Colors.black26 : Colors.grey[300],
              ),
            Container(
              color: Colors.black.withValues(alpha: 0.3),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    size: 42,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
