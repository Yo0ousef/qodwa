import 'package:qodwa/providers/base_person_provider.dart';
import 'package:qodwa/services/person_service.dart';

/// Fetches data from the [Tab3enat] table (females).
class Tabe3atProvider extends BasePersonProvider {
  @override
  String get tableName => 'Tabi3at';

  @override
  Future<void> fetchAll() => runFetch(PersonService().fetchTabe3at);
}
