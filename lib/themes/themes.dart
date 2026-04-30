import 'package:flutter/material.dart';
import 'package:qodwa/values/constants.dart';



class AppTheme {
  // Static constants to avoid redundant instantiation
  static final ThemeData lightTheme = ThemeData(
    primaryColor: kLightPrimaryColor,
    secondaryHeaderColor: kLightSecondaryColor,
    brightness: Brightness.light,
    appBarTheme: const AppBarTheme(
      backgroundColor: kLightSecondaryColor,
      titleTextStyle: TextStyle(
        color: kLightPrimaryColor,
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    primaryColor: kDarkPrimaryColor,
    secondaryHeaderColor: kDarkSecondaryColor,
    brightness: Brightness.dark,
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Color(0xff76ABAE)),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: kDarkSecondaryColor,
      titleTextStyle: TextStyle(
        color: kDarkSecondaryColor,
      ),
    ),
  );
}

