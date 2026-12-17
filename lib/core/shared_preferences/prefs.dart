import 'package:shared_preferences/shared_preferences.dart';

class Prefs {
  static late SharedPreferences _instance;

  static Future<void> init() async {
    _instance = await SharedPreferences.getInstance();
  }

  // --- Generic Getters & Setters ---

  static Future<bool> setBool(String key, bool value) =>
      _instance.setBool(key, value);

  static bool getBool(String key, {bool defaultValue = false}) {
    return _instance.getBool(key) ?? defaultValue;
  }

  static Future<bool> setString(String key, String value) =>
      _instance.setString(key, value);

  static String? getString(String key) {
    return _instance.getString(key);
  }

  static Future<bool> remove(String key) => _instance.remove(key);

  static Set<String> getKeys() => _instance.getKeys();

  // --- Theme Mode Helpers ---

  static const String _themeKey = 'is_dark_mode';

  static Future<bool> saveThemeMode(bool isDark) => setBool(_themeKey, isDark);

  static bool getThemeMode() => getBool(_themeKey, defaultValue: false);
}
