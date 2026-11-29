import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:qodwaa/core/error/exceptions.dart';
import 'package:qodwaa/features/persons/data/models/person_model.dart';
import 'package:qodwaa/core/network/supabase_service.dart';

abstract class PersonRemoteDataSource {
  Future<List<PersonModel>> fetchPersonsFromTable(String tableName);
}

class PersonRemoteDataSourceImpl implements PersonRemoteDataSource {
  final SupabaseClient client;

  PersonRemoteDataSourceImpl({SupabaseClient? client})
      : client = client ?? SupabaseService.client;

  @override
  Future<List<PersonModel>> fetchPersonsFromTable(String tableName) async {
    try {
      final response = await client
          .from(tableName)
          .select()
          .order('id', ascending: true).timeout(Duration(seconds: 5));

      return (response as List<dynamic>)
          .map((row) => PersonModel.fromJson(Map<String, dynamic>.from(row as Map)))
          .toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
