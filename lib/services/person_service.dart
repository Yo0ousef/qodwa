import 'package:qodwa/classes/persons.dart';
import 'package:qodwa/services/supabase_service.dart';

/// Low-level data service. One method per Supabase table.
///
/// To add a new table in the future:
///   1. Add a `static const String _myNewTable = 'MyTable';` constant.
///   2. Add a `Future<List<Person>> fetchMyNew() => _fetchFromTable(_myNewTable);`
class PersonService {
  // ── table names ─────────────────────────────────────────────────────────────
  static const String _sa7abaTable = 'Sa7aba';
  static const String _sa7abiatTable = 'Sa7abiat';
  static const String _tab3eenTable = 'Tabi3een';
  static const String _tab3enatTable = 'Tabi3at';

  // ── public fetch methods ─────────────────────────────────────────────────────
  Future<List<Person>> fetchSa7aba() => _fetchFromTable(_sa7abaTable);
  Future<List<Person>> fetchSa7abiat() => _fetchFromTable(_sa7abiatTable);
  Future<List<Person>> fetchTab3een() => _fetchFromTable(_tab3eenTable);
  Future<List<Person>> fetchTabe3at() => _fetchFromTable(_tab3enatTable);

  // ── private helper ───────────────────────────────────────────────────────────
  Future<List<Person>> _fetchFromTable(String table, {Function(List<Person>)? onSuccess}) async {
    final response = await SupabaseService.client
        .from(table)
        .select()
        .order('id', ascending: true);

    final list = (response as List<dynamic>)
        .map((row) => Person.fromJson(Map<String, dynamic>.from(row as Map)))
        .toList();

    if (onSuccess != null) {
      onSuccess(list);
    }

    return list;
  }
}
