import 'package:flutter/material.dart';
import 'package:qodwa/values/constants.dart';



class AppTheme {
  final kLightTheme = ThemeData(
    primaryColor: kLightPrimaryColor,
    secondaryHeaderColor: kLightSecondaryColor,
    brightness: Brightness.light,
    appBarTheme: AppBarTheme(
      backgroundColor: kLightSecondaryColor,
      titleTextStyle: TextStyle(
        color: kLightPrimaryColor,
      ),
    ),
  );
  final kDarkTheme = ThemeData(
    primaryColor: kDarkPrimaryColor,
    secondaryHeaderColor: kDarkSecondaryColor,
    brightness: Brightness.dark,
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: Color(0xff76ABAE)), // Changes medium text color
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: kDarkSecondaryColor,
      titleTextStyle: TextStyle(
        color: kDarkSecondaryColor,
      ),
    ),
  );

  ThemeData get lightTheme => kLightTheme;
  ThemeData get darkTheme => kDarkTheme;
}
