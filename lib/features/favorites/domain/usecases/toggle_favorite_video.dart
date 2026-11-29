import 'package:qodwaa/features/favorites/domain/entities/favorite_video.dart';
import 'package:qodwaa/features/favorites/domain/repositories/favorites_repository.dart';

class ToggleFavoriteVideo {
  final FavoritesRepository repository;

  ToggleFavoriteVideo(this.repository);

  Future<List<FavoriteVideo>> call(FavoriteVideo video) {
    return repository.toggleFavorite(video);
  }
}
