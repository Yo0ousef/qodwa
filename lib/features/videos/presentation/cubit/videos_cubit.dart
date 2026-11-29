import 'package:bloc/bloc.dart';
import 'dart:async';

class VideosCubit extends Cubit<VideosState> {
  VideosCubit() : super(VideosInitial());
  Timer? _transitionTimer;

  void startTransition() {
    // Delay showing the heavy list until the 1s transition is mostly done
    _transitionTimer?.cancel();
    _transitionTimer = Timer(const Duration(milliseconds: 800), () {
      if (!isClosed) emit(VideosLoaded());
    });
  }

  @override
  Future<void> close() {
    _transitionTimer?.cancel();
    return super.close();
  }

  void hideVideos() {
    emit(VideosInitial());
  }
}

abstract class VideosState {}

class VideosInitial extends VideosState {}

class VideosLoaded extends VideosState {}
