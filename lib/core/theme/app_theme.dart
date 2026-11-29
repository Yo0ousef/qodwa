import 'package:flutter/material.dart';
import 'package:qodwaa/core/theme/app_colors.dart';

class AppTheme {
  // Static constants to avoid redundant instantiation
  static final ThemeData lightTheme = ThemeData(
    primaryColor: kLightPrimaryColor,
    scaffoldBackgroundColor: kLightBackgroundStart,
    cardColor: kLightSurface,
    canvasColor: kLightSurface,
    brightness: Brightness.light,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: kLightTextPrimary),
      bodyMedium: TextStyle(color: kLightTextSecondary),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: kLightPrimaryColor),
      titleTextStyle: TextStyle(
        color: kLightPrimaryColor,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    iconTheme: const IconThemeData(color: kLightPrimaryColor),
    tabBarTheme: TabBarThemeData(indicatorColor: kLightSecondaryColor),
  );

  static final ThemeData darkTheme = ThemeData(
    primaryColor: kDarkPrimaryColor,
    scaffoldBackgroundColor: kDarkBackgroundStart,
    cardColor: kDarkSurface,
    canvasColor: kDarkSurface,
    brightness: Brightness.dark,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: kDarkTextPrimary),
      bodyMedium: TextStyle(color: kDarkTextSecondary),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: kDarkPrimaryColor),
      titleTextStyle: TextStyle(
        color: kDarkPrimaryColor,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    iconTheme: const IconThemeData(color: kDarkPrimaryColor),
    tabBarTheme: TabBarThemeData(indicatorColor: kDarkSecondaryColor),
  );
}
