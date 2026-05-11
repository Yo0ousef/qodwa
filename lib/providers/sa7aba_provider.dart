import 'package:qodwa/providers/base_person_provider.dart';
import 'package:qodwa/services/person_service.dart';

/// Fetches data from the [Sa7aba] table (males).
class Sa7abaProvider extends BasePersonProvider {
  @override
  String get tableName => 'Sa7aba';

  @override
  Future<void> fetchAll() => runFetch(PersonService().fetchSa7aba);
}
