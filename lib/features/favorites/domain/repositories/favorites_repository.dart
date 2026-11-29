import 'package:qodwaa/features/favorites/domain/entities/favorite_video.dart';

abstract class FavoritesRepository {
  Future<List<FavoriteVideo>> getFavoriteVideos();
  Future<List<FavoriteVideo>> toggleFavorite(FavoriteVideo video);
}
