import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/features/persons/domain/entities/person.dart';
import 'package:qodwaa/core/widgets/headers_custom_text.dart';
import 'package:qodwaa/core/widgets/theme_mode_background.dart';
import 'package:qodwaa/features/videos/presentation/cubit/videos_cubit.dart';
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
          surfaceTintColor: Colors.transparent,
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
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                              final isDark =
                                  Theme.of(context).brightness == Brightness.dark;
                              final bone = isDark
                                  ? Colors.white.withValues(alpha: 0.08)
                                  : Colors.black.withValues(alpha: 0.08);
                              return Container(
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? Colors.white.withValues(alpha: 0.05)
                                      : Colors.white,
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
                                      AspectRatio(
                                        aspectRatio: 16 / 9,
                                        child: Container(color: bone),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(20),
                                        child: Column(
                                          children: [
                                            Container(
                                              height: 18,
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                color: bone,
                                                borderRadius: BorderRadius.circular(6),
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Container(
                                              height: 18,
                                              width: 150,
                                              decoration: BoxDecoration(
                                                color: bone,
                                                borderRadius: BorderRadius.circular(6),
                                              ),
                                            ),
                                            const SizedBox(height: 18),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceAround,
                                              children: List.generate(
                                                3,
                                                (_) => Container(
                                                  height: 14,
                                                  width: 72,
                                                  decoration: BoxDecoration(
                                                    color: bone,
                                                    borderRadius: BorderRadius.circular(6),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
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
