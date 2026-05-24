import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/components/headers_custom_text.dart';
import 'package:qodwa/components/theme_mode_background.dart';
import 'package:qodwa/providers/favorites_provider.dart';
import 'package:qodwa/components/video_card.dart';
import 'package:qodwa/screens/home_screen.dart';

class SavedVideosScreen extends ConsumerWidget {
  const SavedVideosScreen({super.key});

  static String id = "Saved Videos Screen";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);

    return ThemeModeBackground(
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
          title: const HeadersCustomText(text: "الفيديوهات المحفوظة", fontSize: 26),
          actions: [
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
        body: Directionality(
          textDirection: TextDirection.rtl,
          child: ThemeModeBackground(
            child: favorites.isEmpty
                ? const Center(
                    child: HeadersCustomText(
                      text: "لا يوجد فيديوهات محفوظة",
                      fontSize: 20,
                    ),
                  )
                : ListView.builder(
                    itemCount: favorites.length,
                    itemBuilder: (context, index) {
                      final video = favorites[index];
                      return VideoCard(
                        title: video.title,
                        link: video.link,
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }
}
