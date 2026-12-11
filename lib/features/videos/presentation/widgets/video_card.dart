import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/core/theme/cubit/theme_cubit.dart';
import 'package:qodwaa/features/favorites/presentation/cubit/favorites_cubit.dart';
import 'package:qodwaa/features/videos/presentation/widgets/video_details_section.dart';
import 'package:qodwaa/features/videos/presentation/widgets/video_player_section.dart';

class VideoCard extends StatelessWidget {
  final String title;
  final String link;

  const VideoCard({
    super.key,
    required this.title,
    required this.link,
  });

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;
    final isDark = themeMode == ThemeMode.dark;
    final favorites = context.watch<FavoritesCubit>().state;
    final isFavorite = favorites.isFavorite(title, link);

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
            VideoPlayerSection(link: link, isDark: isDark),
            VideoDetailsSection(
              title: title,
              link: link,
              isFavorite: isFavorite,
              isDark: isDark,
            ),
          ],
        ),
      ),
    );
  }
}
