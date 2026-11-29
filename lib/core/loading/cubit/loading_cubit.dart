import 'package:flutter_bloc/flutter_bloc.dart';

class LoadingCubit extends Cubit<bool> {
  LoadingCubit() : super(false);

  void showLoader() => emit(true);
  void hideLoader() => emit(false);
}
