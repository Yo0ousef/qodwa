import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/features/favorites/domain/entities/favorite_video.dart';
import 'package:qodwaa/features/favorites/domain/usecases/get_favorite_videos.dart';
import 'package:qodwaa/features/favorites/domain/usecases/toggle_favorite_video.dart';

enum FavoritesStatus { initial, loading, loaded, failure }

class FavoritesState {
  const FavoritesState({
    this.status = FavoritesStatus.initial,
    this.favorites = const [],
    this.errorMessage,
  });

  final FavoritesStatus status;
  final List<FavoriteVideo> favorites;
  final String? errorMessage;

  bool isFavorite(String title, String link) => favorites
      .contains(FavoriteVideo(title: title, link: link));
}

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit({
    required GetFavoriteVideos getFavoriteVideos,
    required ToggleFavoriteVideo toggleFavoriteVideo,
  })  : _getFavoriteVideos = getFavoriteVideos,
        _toggleFavoriteVideo = toggleFavoriteVideo,
        super(const FavoritesState());

  final GetFavoriteVideos _getFavoriteVideos;
  final ToggleFavoriteVideo _toggleFavoriteVideo;
  int _changeVersion = 0;

  Future<void> loadFavorites() async {
    final versionAtStart = _changeVersion;
    emit(FavoritesState(
      status: FavoritesStatus.loading,
      favorites: state.favorites,
    ));
    try {
      final favorites = await _getFavoriteVideos();
      // A load started before a user's toggle must not overwrite that newer
      // state when its storage read finishes.
      if (versionAtStart != _changeVersion || isClosed) return;
      emit(FavoritesState(
        status: FavoritesStatus.loaded,
        favorites: List.unmodifiable(favorites),
      ));
    } catch (error) {
      if (versionAtStart != _changeVersion || isClosed) return;
      emit(FavoritesState(
        status: FavoritesStatus.failure,
        favorites: state.favorites,
        errorMessage: error.toString(),
      ));
    }
  }

  Future<void> toggle(String title, String link) async {
    _changeVersion++;
    final video = FavoriteVideo(title: title, link: link);
    final wasFavorite = state.isFavorite(title, link);
    final optimisticFavorites = wasFavorite
        ? state.favorites.where((favorite) => favorite != video).toList()
        : [...state.favorites, video];
    emit(FavoritesState(
      status: FavoritesStatus.loaded,
      favorites: List.unmodifiable(optimisticFavorites),
    ));
    try {
      final updated = await _toggleFavoriteVideo(video);
      emit(FavoritesState(
        status: FavoritesStatus.loaded,
        favorites: List.unmodifiable(updated),
      ));
    } catch (error) {
      emit(FavoritesState(
        status: FavoritesStatus.failure,
        favorites: List.unmodifiable(wasFavorite
            ? [...state.favorites, video]
            : state.favorites.where((favorite) => favorite != video).toList()),
        errorMessage: error.toString(),
      ));
    }
  }
}
