import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/providers/theme_provider.dart';
import 'package:qodwa/values/constants.dart';

class CustomText extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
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
