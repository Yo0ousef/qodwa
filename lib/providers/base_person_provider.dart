import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';

/// Abstract base for all person-list providers.
///
/// Extend this class for each Supabase table (Sa7aba, Tab3een, etc.).
/// Override [fetchAll] with your specific [PersonService] call.
abstract class BasePersonProvider with ChangeNotifier {
  List<Person> _persons = [];
  bool _isLoading = false;
  bool _hasFetched = false;

  List<Person> get persons   => _persons;
  bool get isLoading         => _isLoading;
  bool get hasFetched        => _hasFetched;

  /// Fetches from the network only if not already fetched.
  Future<void> fetchIfNeeded() async {
    print('🔄 [${runtimeType}] fetchIfNeeded called (hasFetched: $_hasFetched, isLoading: $_isLoading)');
    if (_hasFetched || _isLoading) return;
    await fetchAll();
  }

  /// Implement this in each subclass to call the correct [PersonService] method.
  Future<void> fetchAll();

  /// Shared helper — call this inside [fetchAll] to set state correctly.
  Future<void> runFetch(Future<List<Person>> Function() fetcher) async {
    _isLoading = true;
    notifyListeners();
    try {
      print('📡 [${runtimeType}] Starting fetch from Supabase...');
      _persons = await fetcher();
      _hasFetched = true;
      print('✅ [${runtimeType}] Fetch completed: ${_persons.length} items found.');
    } catch (e, stack) {
      // 🚨 Detailed logging: crucial for finding the exact row or type error
      print('🚨 [${runtimeType}] Error during fetch: $e');
      print('Stacktrace: $stack');
      _persons = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
