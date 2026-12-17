import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/core/shared_preferences/prefs.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit()
      : super(Prefs.getThemeMode() ? ThemeMode.dark : ThemeMode.light);

  void toggleTheme(bool isDark) {
    Prefs.saveThemeMode(isDark);
    emit(isDark ? ThemeMode.dark : ThemeMode.light);
  }

  void setThemeMode(ThemeMode mode) {
    Prefs.saveThemeMode(mode == ThemeMode.dark);
    emit(mode);
  }
}
