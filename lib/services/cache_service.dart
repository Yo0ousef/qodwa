import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:qodwa/classes/persons.dart';

class CacheService {
  static const String _personsPrefix = 'cached_persons_';

  static Future<void> savePersons(String table, List<Person> persons) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = persons.map((p) => p.toJson()).toList();
    await prefs.setString('$_personsPrefix$table', json.encode(jsonList));
  }

  static Future<List<Person>?> getPersons(String table) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('$_personsPrefix$table');
    if (jsonString == null) return null;

    try {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((j) => Person.fromJson(j)).toList();
    } catch (e) {
      print('🚨 Error decoding cached persons for $table: $e');
      return null;
    }
  }

  static Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys().where((k) => k.startsWith(_personsPrefix));
    for (final key in keys) {
      await prefs.remove(key);
    }
  }
}
