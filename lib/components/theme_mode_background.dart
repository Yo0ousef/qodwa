
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/providers/theme_provider.dart';
import 'package:qodwa/themes/themes.dart';

class ThemeModeBackground extends ConsumerWidget {
  const ThemeModeBackground( {super.key , required this.child});
final Widget child ;
  @override
  Widget build(BuildContext context , WidgetRef  ref) {
    final themeMode = ref.watch(themeModeProvider);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: themeMode == ThemeMode.dark
              ? [
                  AppTheme.darkTheme.secondaryHeaderColor,
                  AppTheme.darkTheme.primaryColor,
                ]
              : [
                  AppTheme.lightTheme.secondaryHeaderColor,
                  AppTheme.lightTheme.primaryColor,
                ],
        ),
      ),
      child: child,
    );

  }
}
