import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/core/theme/cubit/theme_cubit.dart';
import 'package:qodwaa/core/theme/app_colors.dart';
import 'package:qodwaa/core/utils/screen_dimensions.dart';

class HeadersCustomText extends StatelessWidget {
  final String text;
  final FontWeight fontWeight;
  final double fontSize;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const HeadersCustomText({
    super.key,
    required this.text,
    this.fontWeight = FontWeight.bold,
    this.fontSize = 25,
    this.color,
    this.textAlign,
    this.maxLines = 2,
    this.overflow = TextOverflow.ellipsis,
  });

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;
    final scaledFontSize = responsiveFontSize(context, fontSize);
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        text,
        maxLines: maxLines,
        overflow: overflow,
        textAlign: textAlign ?? TextAlign.center,
        style: TextStyle(
          color: color ??
              (themeMode == ThemeMode.light
                  ? kLightPrimaryColor
                  : kDarkPrimaryColor),
          fontWeight: fontWeight,
          fontSize: scaledFontSize,
        ),
      ),
    );
  }
}
