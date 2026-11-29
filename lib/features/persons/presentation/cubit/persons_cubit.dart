import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/features/persons/domain/entities/person.dart';
import 'package:qodwaa/features/persons/domain/usecases/get_cached_persons.dart';
import 'package:qodwaa/features/persons/domain/usecases/refresh_persons_by_category.dart';
import 'package:qodwaa/features/persons/presentation/cubit/persons_state.dart';

export 'persons_state.dart';

class PersonCategoryCubit extends Cubit<PersonsState> {
  final GetCachedPersons getCachedPersons;
  final RefreshPersonsByCategory refreshPersonsByCategory;
  final String tableName;
  bool _hasFetched = false;
  bool _isFetching = false;

  PersonCategoryCubit({
    required this.tableName,
    required this.getCachedPersons,
    required this.refreshPersonsByCategory,
  }) : super(PersonsInitial());

  bool get hasFetched => _hasFetched;

  Future<void> fetchIfNeeded() async {
    if (_hasFetched || _isFetching) return;

    _isFetching = true;
    try {
      final cached = await getCachedPersons(tableName);
      if (cached != null && cached.isNotEmpty) {
        _hasFetched = true;
        emit(PersonsLoaded(cached));
      } else {
        emit(PersonsLoading(persons: state.persons));
      }
      await _refresh(state.persons);
    } catch (error) {
      emit(PersonsError(error.toString(), persons: state.persons));
    } finally {
      _isFetching = false;
    }
  }

  Future<void> refresh() => fetchAll();

  Future<void> fetchAll() async {
    if (_isFetching) return;
    _isFetching = true;
    final currentList = state.persons;
    try {
      await _refresh(currentList);
    } finally {
      _isFetching = false;
    }
  }

  Future<void> _refresh(List<Person> currentList) async {
    emit(PersonsLoading(persons: currentList));
    try {
      final fetchedList = await refreshPersonsByCategory(tableName);
      _hasFetched = true;
      emit(PersonsLoaded(fetchedList));
    } catch (error) {
      emit(PersonsError(error.toString(), persons: currentList));
    }
  }
}

class Sa7abaCubit extends PersonCategoryCubit {
  Sa7abaCubit({
    required super.getCachedPersons,
    required super.refreshPersonsByCategory,
  }) : super(tableName: 'Sa7aba');
}

class Sa7abiatCubit extends PersonCategoryCubit {
  Sa7abiatCubit({
    required super.getCachedPersons,
    required super.refreshPersonsByCategory,
  }) : super(tableName: 'Sa7abiat');
}

class Tab3eenCubit extends PersonCategoryCubit {
  Tab3eenCubit({
    required super.getCachedPersons,
    required super.refreshPersonsByCategory,
  }) : super(tableName: 'Tabi3een');
}

class Tabe3atCubit extends PersonCategoryCubit {
  Tabe3atCubit({
    required super.getCachedPersons,
    required super.refreshPersonsByCategory,
  }) : super(tableName: 'Tabi3at');
}
