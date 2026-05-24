import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:qodwa/components/custom_text.dart';
import 'package:qodwa/providers/theme_provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:qodwa/providers/favorites_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoCard extends ConsumerStatefulWidget {
  final String title;
  final String link;

  const VideoCard({
    super.key,
    required this.title,
    required this.link,
  });

  @override
  ConsumerState<VideoCard> createState() => _VideoCardState();
}

class _VideoCardState extends ConsumerState<VideoCard> {
  late YoutubePlayerController _controller;
  bool _isPlayerReady = false;

  @override
  void initState() {
    super.initState();
    final videoID = YoutubePlayer.convertUrlToId(widget.link);
    _controller = YoutubePlayerController(
      initialVideoId: videoID ?? '',
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        disableDragSeek: false,
        loop: false,
        isLive: false,
        forceHD: false,
        enableCaption: true,
      ),
    )..addListener(() {
        if (_controller.value.isReady && !_isPlayerReady && mounted) {
          setState(() {
            _isPlayerReady = true;
          });
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final isDark = themeMode == ThemeMode.dark;
    final favorites = ref.watch(favoritesProvider);
    final isFavorited =
        favorites.any((v) => v.title == widget.title && v.link == widget.link);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.1)
              : Colors.black.withValues(alpha: 0.05),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.4)
                : Colors.black.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Video Section
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  YoutubePlayer(
                    controller: _controller,
                    showVideoProgressIndicator: true,
                    progressIndicatorColor: Colors.amber,
                    progressColors: const ProgressBarColors(
                      playedColor: Colors.amber,
                      handleColor: Colors.amberAccent,
                    ),
                    // Customizing actions to REMOVE the FullScreenButton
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
                        setState(() {
                          _isPlayerReady = true;
                        });
                      }
                    },
                  ),
                  // Loading indicator before player is ready
                  if (!_isPlayerReady)
                    Positioned.fill(
                      child: Container(
                        color: isDark ? Colors.black26 : Colors.grey[200],
                        child: Center(
                          child: Skeletonizer(
                            enabled: true,
                            child: Icon(
                              Icons.play_circle_outline,
                              size: 64,
                              color: isDark ? Colors.white70 : Colors.black54,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            // Details Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: isDark
                      ? [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.1)
                        ]
                      : [
                          Colors.transparent,
                          Colors.grey.withValues(alpha: 0.05)
                        ],
                ),
              ),
              child: Column(
                children: [
                  CustomText(
                    text: widget.title,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                  const SizedBox(height: 8),
                  // Subtle indicator of video source
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      GestureDetector(
                          onTap: () {
                            ref
                                .read(favoritesProvider.notifier)
                                .toggleFavorite(widget.title, widget.link);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(isFavorited
                                    ? 'تم الحذف من المفضلة'
                                    : 'تمت الإضافة إلى المفضلة'),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              FaIcon(
                                isFavorited
                                    ? FontAwesomeIcons.solidBookmark
                                    : FontAwesomeIcons.bookmark,
                                size: 15,
                                color: isFavorited
                                    ? Colors.amber
                                    : (isDark
                                        ? Colors.white38
                                        : Colors.black38),
                              ),
                              const SizedBox(width: 8),
                              CustomText(
                                text: isFavorited
                                    ? "في المفضلة"
                                    : "إضافة إلى المفضلة",
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: isFavorited
                                    ? Colors.amber
                                    : (isDark
                                        ? Colors.white38
                                        : Colors.black38),
                              ),
                            ],
                          )),
                      GestureDetector(
                        onTap: () {
                          // ignore: deprecated_member_use
                          Share.share(
                              ' ${widget.link} : ${widget.title} , تمت المشاركة من تطبيق قدوة');
                        },
                        child: Row(
                          children: [
                            FaIcon(
                              FontAwesomeIcons.share,
                              size: 15,
                              color: Colors.green,
                            ),
                            const SizedBox(width: 8),
                            CustomText(
                              text: "مشاركة الفيديو",
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white38 : Colors.black38,
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          launchUrl(Uri.parse(widget.link));
                        },
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FaIcon(
                              FontAwesomeIcons.youtube,
                              size: 15,
                              color: Colors.red,
                            ),
                            const SizedBox(width: 8),
                            CustomText(
                              text: "افتح في يوتيوب",
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white38 : Colors.black38,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
