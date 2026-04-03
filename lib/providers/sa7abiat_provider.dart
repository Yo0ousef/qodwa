import 'package:qodwa/providers/base_person_provider.dart';
import 'package:qodwa/services/person_service.dart';

/// Fetches data from the [Sa7abiat] table (females).
class Sa7abiatProvider extends BasePersonProvider {
  @override
  Future<void> fetchAll() => runFetch(PersonService().fetchSa7abiat);
}
