import 'package:qodwaa/features/persons/domain/entities/person.dart';

abstract class PersonRepository {
  /// Forces a remote fetch from Supabase and updates local cache.
  Future<List<Person>> refreshPersonsByCategory(String categoryTable);

  /// Get cached persons directly if available.
  Future<List<Person>?> getCachedPersons(String categoryTable);
}
