import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/providers/theme_provider.dart';
import 'package:qodwa/values/constants.dart';

class HeadersCustomText extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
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
