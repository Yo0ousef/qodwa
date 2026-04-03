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
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: screenHeight(context) * .15,
        width: width,
        margin: EdgeInsets.symmetric(
            horizontal: screenWidth(context) * .04,
            vertical: screenHeight(context) * .01),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(
            Radius.circular(
              15,
            ),
          ),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 2,
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: themeMode == ThemeMode.light
                  ? kLightPrimaryColor
                  : kDarkPrimaryColor,
              fontSize: screenWidth(context) * .075,
            ),
          ),
        ),
      ),
    );
  }
}
