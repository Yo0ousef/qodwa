import 'package:qodwaa/features/persons/data/datasources/person_local_datasource.dart';
import 'package:qodwaa/features/persons/data/datasources/person_remote_datasource.dart';
import 'package:qodwaa/features/persons/domain/entities/person.dart';
import 'package:qodwaa/features/persons/domain/repositories/person_repository.dart';

class PersonRepositoryImpl implements PersonRepository {
  final PersonRemoteDataSource remoteDataSource;
  final PersonLocalDataSource localDataSource;

  PersonRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<Person>> refreshPersonsByCategory(String categoryTable) async {
    final remoteModels = await remoteDataSource.fetchPersonsFromTable(categoryTable);
    if (remoteModels.isNotEmpty) {
      await localDataSource.cachePersons(categoryTable, remoteModels);
    }
    return remoteModels;
  }

  @override
  Future<List<Person>?> getCachedPersons(String categoryTable) async {
    return await localDataSource.getPersons(categoryTable);
  }
}
