import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:qodwa/components/headers_custom_text.dart';
import 'package:qodwa/components/video_card.dart';
import 'package:qodwa/components/theme_mode_background.dart';
import 'package:qodwa/values/screen_dimensions.dart';

import 'package:flutter/services.dart';

class VideosScreen extends StatefulWidget {
  const VideosScreen({super.key, required this.person});
  final Person person;
  static String id = "Videos Screen";

  @override
  State<VideosScreen> createState() => _VideosScreenState();
}

class _VideosScreenState extends State<VideosScreen> {
  bool _isTransitionFinished = false;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    // Delay showing the heavy list until the 1s transition is mostly done
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _isTransitionFinished = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: HeadersCustomText(text: widget.person.nickname, fontSize: 24),
      ),
      body: PopScope(
        onPopInvokedWithResult: (didPop, result) {
          // Immediately hide videos when the back button is pressed
          if (mounted) {
            setState(() {
              _isTransitionFinished = false;
            });
          }
        },
        child: ThemeModeBackground(
          child: Padding(
            padding: EdgeInsets.only(
              right: screenHeight(context) * .01,
              left: screenHeight(context) * .01,
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: !_isTransitionFinished
                  ? const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    )
                  : ListView.builder(
                      key: const ValueKey('video_list'),
                      itemCount: widget.person.videos.length,
                      itemBuilder: (context, index) {
                        final entry =
                            widget.person.videos.entries.elementAt(index);
                        return VideoCard(
                          title: entry.value['title']?.toString() ?? '',
                          link: entry.value['link']?.toString() ??
                              entry.value['content']?.toString() ??
                              '',
                        );
                      },
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
