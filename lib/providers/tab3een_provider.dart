import 'package:qodwa/providers/base_person_provider.dart';
import 'package:qodwa/services/person_service.dart';

/// Fetches data from the [Tab3een] table (males).
class Tab3eenProvider extends BasePersonProvider {
  @override
  Future<void> fetchAll() => runFetch(PersonService().fetchTab3een);
}
