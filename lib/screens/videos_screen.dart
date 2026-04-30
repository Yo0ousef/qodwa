import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';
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
  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.person.nickname,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: ThemeModeBackground(
        child: Padding(
          padding: EdgeInsets.only(
            top: screenHeight(context) * .04,
            right: screenHeight(context) * .01,
            left: screenHeight(context) * .01,
          ),
          child: ListView(
            children: [
              ...widget.person.videos.entries
                  .map(
                    (entry) => VideoCard(
                      title: entry.value['title']?.toString() ?? '',
                      link: entry.value['link']?.toString() ??
                          entry.value['content']?.toString() ??
                          '',
                    ),
                  )
                  .toList(),
            ],
          ),
        ),
      ),
    );
  }
}
