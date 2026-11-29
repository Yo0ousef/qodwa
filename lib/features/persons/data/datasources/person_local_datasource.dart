import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:qodwaa/core/error/exceptions.dart';
import 'package:qodwaa/features/persons/data/models/person_model.dart';

abstract class PersonLocalDataSource {
  Future<void> cachePersons(String table, List<PersonModel> persons);
  Future<List<PersonModel>?> getPersons(String table);
  Future<void> clearCache();
}

class PersonLocalDataSourceImpl implements PersonLocalDataSource {
  static const String _personsPrefix = 'cached_persons_';
  final SharedPreferences? sharedPreferences;

  PersonLocalDataSourceImpl({this.sharedPreferences});

  Future<SharedPreferences> get _prefs async {
    return sharedPreferences ?? await SharedPreferences.getInstance();
  }

  @override
  Future<void> cachePersons(String table, List<PersonModel> persons) async {
    try {
      final prefs = await _prefs;
      final jsonList = persons.map((p) => p.toJson()).toList();
      await prefs.setString('$_personsPrefix$table', json.encode(jsonList));
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<List<PersonModel>?> getPersons(String table) async {
    try {
      final prefs = await _prefs;
      final jsonString = prefs.getString('$_personsPrefix$table');
      if (jsonString == null) return null;

      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((j) => PersonModel.fromJson(j)).toList();
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> clearCache() async {
    try {
      final prefs = await _prefs;
      final keys = prefs.getKeys().where((k) => k.startsWith(_personsPrefix));
      for (final key in keys) {
        await prefs.remove(key);
      }
    } catch (e) {
      throw CacheException(e.toString());
    }
  }
}
