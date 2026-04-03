import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/providers/theme_provider.dart';

class DetailsCustomText extends ConsumerWidget {
  final String text;
  final FontWeight fontWeight;
  final double fontSize;
  final Color? color;
  const DetailsCustomText(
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
                ? Colors.black
                : Colors.white,
        fontWeight: fontWeight,
        fontSize: fontSize,
      ),
    );
  }
}
