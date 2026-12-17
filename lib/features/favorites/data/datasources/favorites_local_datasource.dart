import 'dart:convert';
import 'package:qodwaa/core/shared_preferences/prefs.dart';
import 'package:qodwaa/features/favorites/data/models/favorite_video_model.dart';

abstract class FavoritesLocalDataSource {
  Future<List<FavoriteVideoModel>> getFavoriteVideos();
  Future<void> saveFavoriteVideos(List<FavoriteVideoModel> videos);
}

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  static const String _favKey = 'favorite_videos';

  @override
  Future<List<FavoriteVideoModel>> getFavoriteVideos() async {
    final jsonString = Prefs.getString(_favKey);
    if (jsonString != null && jsonString.isNotEmpty) {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((j) => FavoriteVideoModel.fromJson(j)).toList();
    }
    return [];
  }

  @override
  Future<void> saveFavoriteVideos(List<FavoriteVideoModel> videos) async {
    final jsonList = videos.map((v) => v.toJson()).toList();
    await Prefs.setString(_favKey, json.encode(jsonList));
  }
}
