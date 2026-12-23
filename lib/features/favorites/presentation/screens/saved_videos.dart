import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/core/widgets/headers_custom_text.dart';
import 'package:qodwaa/core/widgets/theme_mode_background.dart';
import 'package:qodwaa/features/favorites/presentation/cubit/favorites_cubit.dart';
import 'package:qodwaa/features/videos/presentation/widgets/video_card.dart';
import 'package:qodwaa/features/home/presentation/screens/home_screen.dart';

class SavedVideosScreen extends StatelessWidget {
  const SavedVideosScreen({super.key});

  static String id = "Saved Videos Screen";

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) => ThemeModeBackground(
      child: Scaffold(
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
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
            child: state.status == FavoritesStatus.loading &&
                    state.favorites.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : state.status == FavoritesStatus.failure &&
                        state.favorites.isEmpty
                    ? Center(
                        child: Text(state.errorMessage ?? 'Unable to load saved videos'),
                      )
                    : state.favorites.isEmpty
                ? const Center(
                    child: HeadersCustomText(
                      text: "لا يوجد فيديوهات محفوظة",
                      fontSize: 20,
                    ),
                  )
                : ListView.builder(
                    itemCount: state.favorites.length,
                    itemBuilder: (context, index) {
                      final video = state.favorites[index];
                      return VideoCard(
                        title: video.title,
                        link: video.link,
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
