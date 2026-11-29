import 'package:qodwaa/features/persons/domain/entities/person.dart';
import 'package:qodwaa/features/persons/domain/repositories/person_repository.dart';

class RefreshPersonsByCategory {
  final PersonRepository repository;

  RefreshPersonsByCategory(this.repository);

  Future<List<Person>> call(String categoryTable) {
    return repository.refreshPersonsByCategory(categoryTable);
  }
}
