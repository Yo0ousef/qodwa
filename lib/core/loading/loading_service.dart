import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/core/loading/cubit/loading_cubit.dart';

extension LoadingExtension on BuildContext {
  /// Shows the global loading overlay.
  void showLoader() {
    read<LoadingCubit>().showLoader();
  }

  /// Hides the global loading overlay.
  void hideLoader() {
    read<LoadingCubit>().hideLoader();
  }
}
