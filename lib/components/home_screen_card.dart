import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/providers/theme_provider.dart';
import 'package:qodwa/values/constants.dart';
import 'package:qodwa/values/screen_dimensions.dart';

class HomeScreenCard extends ConsumerWidget {
  final String text;
  final double width;
  final VoidCallback onTap;
  const HomeScreenCard({
    super.key,
    required this.text,
    required this.width,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: screenHeight(context) * .18,
        width: width,
        margin: EdgeInsets.symmetric(
            horizontal: screenWidth(context) * .05,
            vertical: screenHeight(context) * .015),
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
              color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.1),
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
                size: screenWidth(context) * 0.1,
                color: isDark ? kDarkSecondaryColor : kLightPrimaryColor,
              ),
              const SizedBox(height: 12),
              Text(
                text,
                style: TextStyle(
                  color: isDark ? Colors.white : kLightPrimaryColor,
                  fontSize: screenWidth(context) * .06,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
