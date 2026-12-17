import 'dart:convert';
import 'package:qodwaa/core/error/exceptions.dart';
import 'package:qodwaa/core/shared_preferences/prefs.dart';
import 'package:qodwaa/features/persons/data/models/person_model.dart';

abstract class PersonLocalDataSource {
  Future<void> cachePersons(String table, List<PersonModel> persons);
  Future<List<PersonModel>?> getPersons(String table);
  Future<void> clearCache();
}

class PersonLocalDataSourceImpl implements PersonLocalDataSource {
  static const String _personsPrefix = 'cached_persons_';

  PersonLocalDataSourceImpl();

  @override
  Future<void> cachePersons(String table, List<PersonModel> persons) async {
    try {
      final jsonList = persons.map((p) => p.toJson()).toList();
      await Prefs.setString('$_personsPrefix$table', json.encode(jsonList));
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<List<PersonModel>?> getPersons(String table) async {
    try {
      final jsonString = Prefs.getString('$_personsPrefix$table');
      if (jsonString == null || jsonString.isEmpty) return null;

      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((j) => PersonModel.fromJson(j)).toList();
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> clearCache() async {
    try {
      final keys = Prefs.getKeys().where((k) => k.startsWith(_personsPrefix));
      for (final key in keys) {
        await Prefs.remove(key);
      }
    } catch (e) {
      throw CacheException(e.toString());
    }
  }
}
