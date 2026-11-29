import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/core/theme/cubit/theme_cubit.dart';
import 'package:qodwaa/core/theme/app_colors.dart';

class ThemeModeBackground extends StatelessWidget {
  const ThemeModeBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;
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
