import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/providers/theme_provider.dart';
import 'package:qodwa/values/constants.dart';

class ThemeModeBackground extends ConsumerWidget {
  const ThemeModeBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: themeMode == ThemeMode.dark
              ? [
                  kDarkBackgroundStart,
                  kDarkBackgroundEnd,
                ]
              : [
                  kLightBackgroundStart,
                  kLightBackgroundEnd,
                ],
        ),
      ),
      child: child,
    );
  }
}
