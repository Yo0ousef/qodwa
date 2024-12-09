import 'package:flutter/material.dart';

class AppColors {
  static const Color seedColor = Colors.red;
}

class AppTheme {
  final _lightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.seedColor,
      brightness: Brightness.light,
    ),
  );
  final _dartTheme = ThemeData(
    scaffoldBackgroundColor: Colors.grey.shade500,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.grey.shade800,
      titleTextStyle: TextStyle(
        color: Colors.white,
      ),
    ),
    brightness: Brightness.dark,
  );

  ThemeData get lightTheme => _lightTheme;

  ThemeData get darkTheme => _dartTheme;
}
