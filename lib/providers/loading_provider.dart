import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A global provider to manage the application's loading state.
/// This can be used to trigger the global loading overlay.
final loadingProvider = StateProvider<bool>((ref) => false);
