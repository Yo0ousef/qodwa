import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/core/theme/cubit/theme_cubit.dart';
import 'package:qodwaa/core/theme/app_colors.dart';

class HeadersCustomText extends StatelessWidget {
  final String text;
  final FontWeight fontWeight;
  final double fontSize;
  final Color? color;
  final TextAlign? textAlign;
  const HeadersCustomText(
      {super.key,
      required this.text,
      this.fontWeight = FontWeight.bold,
      this.fontSize = 25,
      this.color,
      this.textAlign});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;
    return Text(
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      text,
      textAlign: textAlign ?? TextAlign.center,
      style: TextStyle(
        color: themeMode == ThemeMode.light
            ? kLightPrimaryColor
            : kDarkPrimaryColor,
        fontWeight: fontWeight,
        fontSize: fontSize,
      ),
    );
  }
}
