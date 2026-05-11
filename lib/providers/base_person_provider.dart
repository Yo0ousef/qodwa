import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:qodwa/services/cache_service.dart';

/// Abstract base for all person-list providers.
abstract class BasePersonProvider with ChangeNotifier {
  List<Person> _persons = [];
  bool _isLoading = false;
  bool _hasFetched = false;

  List<Person> get persons   => _persons;
  bool get isLoading         => _isLoading;
  bool get hasFetched        => _hasFetched;

  /// Subclasses must provide the Supabase table name for caching.
  String get tableName;

  /// Fetches from cache first, then triggers a background refresh from Supabase.
  Future<void> fetchIfNeeded() async {
    print('🔄 [${runtimeType}] fetchIfNeeded called (hasFetched: $_hasFetched, isLoading: $_isLoading)');
    if (_hasFetched || _isLoading) return;

    // 1. Try to load from Cache first for instant UI response
    final cached = await CacheService.getPersons(tableName);
    if (cached != null && cached.isNotEmpty) {
      print('📦 [${runtimeType}] Loaded ${cached.length} items from Cache.');
      _persons = cached;
      _hasFetched = true;
      notifyListeners();
    }

    // 2. Trigger a fetch from Supabase to ensure data is up to date (Background Refresh)
    await fetchAll();
  }

  /// Forces a fresh fetch from Supabase, ignoring cache.
  Future<void> refresh() async {
    print('🔄 [${runtimeType}] Manual refresh triggered.');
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
      final fetchedList = await fetcher();
      if (fetchedList.isNotEmpty) {
        _persons = fetchedList;
        _hasFetched = true;
        // Update Cache
        await CacheService.savePersons(tableName, _persons);
        print('✅ [${runtimeType}] Fetch completed and cached: ${_persons.length} items.');
      }
    } catch (e, stack) {
      print('🚨 [${runtimeType}] Error during fetch: $e');
      print('Stacktrace: $stack');
      // If we have cached data, don't clear it on error
      if (_persons.isEmpty) {
        _persons = [];
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
