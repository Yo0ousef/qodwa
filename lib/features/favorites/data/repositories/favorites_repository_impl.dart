import 'package:qodwaa/features/favorites/data/datasources/favorites_local_datasource.dart';
import 'package:qodwaa/features/favorites/data/models/favorite_video_model.dart';
import 'package:qodwaa/features/favorites/domain/entities/favorite_video.dart';
import 'package:qodwaa/features/favorites/domain/repositories/favorites_repository.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesLocalDataSource localDataSource;

  FavoritesRepositoryImpl({required this.localDataSource});

  @override
  Future<List<FavoriteVideo>> getFavoriteVideos() async {
    return await localDataSource.getFavoriteVideos();
  }

  @override
  Future<List<FavoriteVideo>> toggleFavorite(FavoriteVideo video) async {
    final currentList = await localDataSource.getFavoriteVideos();
    final model = FavoriteVideoModel.fromEntity(video);

    List<FavoriteVideoModel> updatedList;
    if (currentList.contains(model)) {
      updatedList = currentList.where((v) => v != model).toList();
    } else {
      updatedList = [...currentList, model];
    }

    await localDataSource.saveFavoriteVideos(updatedList);
    return updatedList;
  }
}
