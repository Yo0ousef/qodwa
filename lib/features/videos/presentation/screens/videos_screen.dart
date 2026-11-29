import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/features/persons/domain/entities/person.dart';
import 'package:qodwaa/core/widgets/headers_custom_text.dart';
import 'package:qodwaa/core/widgets/theme_mode_background.dart';
import 'package:qodwaa/features/videos/presentation/cubit/videos_cubit.dart';
import 'package:qodwaa/core/utils/screen_dimensions.dart';
import 'package:qodwaa/features/home/presentation/screens/home_screen.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:flutter/services.dart';
import 'package:qodwaa/features/videos/presentation/widgets/video_card.dart';

class VideosScreen extends StatelessWidget {
  const VideosScreen({super.key, required this.person});
  final Person person;
  static String id = "Videos Screen";

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return BlocProvider(
      create: (context) => VideosCubit()..startTransition(),
      child: Scaffold(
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
          title: HeadersCustomText(text: person.nameUi, fontSize: 24),
          actions: [
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
        body: ThemeModeBackground(
          child: Padding(
            padding: EdgeInsets.only(
              right: screenHeight(context) * .01,
              left: screenHeight(context) * .01,
            ),
            child: BlocBuilder<VideosCubit, VideosState>(
              builder: (context, state) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: state is VideosInitial
                      ? Skeletonizer(
                          enabled: true,
                          child: ListView.builder(
                            key: const ValueKey('video_list_skeleton'),
                            itemCount: 4,
                            itemBuilder: (context, index) {
                              return const VideoCard(
                                title: 'عنوان تجريبي هنا',
                                link:
                                    'https://youtu.be/kPkXDbCCVxs',
                              );
                            },
                          ),
                        )
                      : ListView.builder(
                          key: const ValueKey('video_list'),
                          itemCount: person.videos.length,
                          itemBuilder: (context, index) {
                            final videoEntries =
                                person.videos.entries.toList();
                            final entry = videoEntries[index];
                            return VideoCard(
                              title: entry.value['title']?.toString() ?? '',
                              link: entry.value['content']?.toString() ?? '',
                            );
                          },
                        ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
