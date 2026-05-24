import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:qodwa/components/headers_custom_text.dart';
import 'package:qodwa/components/video_card.dart';
import 'package:qodwa/components/theme_mode_background.dart';
import 'package:qodwa/values/screen_dimensions.dart';
import 'package:qodwa/screens/home_screen.dart';
import 'package:skeletonizer/skeletonizer.dart';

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
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.home),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
                (route) => false);
          },
        ),
        centerTitle: true,
        title: HeadersCustomText(text: widget.person.name_ui, fontSize: 24),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios),
            onPressed: () => Navigator.pop(context),
          ),
        ],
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
                  ? Skeletonizer(
                      enabled: true,
                      child: ListView.builder(
                        key: const ValueKey('video_list_skeleton'),
                        itemCount: 4,
                        itemBuilder: (context, index) {
                          return const VideoCard(
                            title: 'عنوان تجريبي هنا',
                            link: 'https://www.youtube.com/watch?v=dQw4w9WgXcQ',
                          );
                        },
                      ),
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
