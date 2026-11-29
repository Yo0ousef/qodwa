import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/core/theme/cubit/theme_cubit.dart';
import 'package:qodwaa/core/theme/app_colors.dart';

class CustomText extends StatelessWidget {
  final String text;
  final FontWeight fontWeight;
  final double fontSize;
  final Color? color;
  const CustomText(
      {super.key,
      required this.text,
      this.fontWeight = FontWeight.bold,
      this.fontSize = 25,
      this.color});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;
    return Text(
      text,
      style: TextStyle(
        color: color != null
            ? color
            : themeMode == ThemeMode.light
                ? kLightPrimaryColor
                : Colors.white70,
        fontWeight: fontWeight,
        fontSize: fontSize,
      ),
    );
  }
}
