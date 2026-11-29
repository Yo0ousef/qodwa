import 'package:qodwaa/features/persons/domain/entities/person.dart';
import 'package:qodwaa/features/persons/domain/repositories/person_repository.dart';

class GetCachedPersons {
  final PersonRepository repository;

  GetCachedPersons(this.repository);

  Future<List<Person>?> call(String categoryTable) {
    return repository.getCachedPersons(categoryTable);
  }
}
