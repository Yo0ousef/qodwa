import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/providers/loading_provider.dart';

extension LoadingExtension on BuildContext {
  /// Shows the global loading overlay.
  void showLoader(WidgetRef ref) {
    ref.read(loadingProvider.notifier).state = true;
  }

  /// Hides the global loading overlay.
  void hideLoader(WidgetRef ref) {
    ref.read(loadingProvider.notifier).state = false;
  }
}
