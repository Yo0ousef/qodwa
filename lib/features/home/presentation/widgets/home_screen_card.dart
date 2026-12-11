import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/core/theme/cubit/theme_cubit.dart';
import 'package:qodwaa/core/theme/app_colors.dart';
import 'package:qodwaa/core/utils/screen_dimensions.dart';

class HomeScreenCard extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const HomeScreenCard({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;
    final isDark = themeMode == ThemeMode.dark;

    double cardWidth = screenWidth(context) * .42;
    if (cardWidth < 140) cardWidth = 140;
    if (cardWidth > 240) cardWidth = 240;

    double cardHeight = screenHeight(context) * .18;
    if (cardHeight < 140) cardHeight = 140;
    if (cardHeight > 240) cardHeight = 240;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: cardHeight,
        width: cardWidth,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    Colors.white.withValues(alpha: .15),
                    Colors.white.withValues(alpha: .05),
                  ]
                : [
                    Colors.white,
                    Colors.white.withValues(alpha: .8),
                  ],
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.08),
              spreadRadius: 0,
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
          border: Border.all(
            color: Colors.white.withValues(alpha: isDark ? 0.1 : 0.6),
            width: 1,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                isDark ? Colors.black26 : Colors.black.withValues(alpha: .02),
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                text == 'صحابة'
                    ? Icons.people_rounded
                    : text == 'تابعين'
                        ? Icons.history_edu_rounded
                        : text == 'نصوص'
                            ? Icons.menu_book_rounded
                            : text == 'فيديوهات'
                                ? Icons.play_circle_fill_rounded
                                : Icons.star_rounded,
                size: (cardWidth * 0.25).clamp(32.0, 56.0),
                color: isDark ? kDarkSecondaryColor : kLightPrimaryColor,
              ),
              const SizedBox(height: 12),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    text,
                    style: TextStyle(
                      color: isDark ? Colors.white : kLightPrimaryColor,
                      fontSize: responsiveFontSize(context, 20),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
