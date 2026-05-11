import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteVideo {
  final String title;
  final String link;

  FavoriteVideo({required this.title, required this.link});

  Map<String, dynamic> toJson() => {'title': title, 'link': link};

  factory FavoriteVideo.fromJson(Map<String, dynamic> json) {
    return FavoriteVideo(
      title: json['title'] ?? '',
      link: json['link'] ?? '',
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FavoriteVideo &&
          runtimeType == other.runtimeType &&
          title == other.title &&
          link == other.link;

  @override
  int get hashCode => title.hashCode ^ link.hashCode;
}

class FavoritesNotifier extends StateNotifier<List<FavoriteVideo>> {
  FavoritesNotifier() : super([]) {
    _loadFavorites();
  }

  static const String _favKey = 'favorite_videos';

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_favKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      state = jsonList.map((j) => FavoriteVideo.fromJson(j)).toList();
    }
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = state.map((v) => v.toJson()).toList();
    await prefs.setString(_favKey, json.encode(jsonList));
  }

  void toggleFavorite(String title, String link) {
    final video = FavoriteVideo(title: title, link: link);
    if (state.contains(video)) {
      state = state.where((v) => v != video).toList();
    } else {
      state = [...state, video];
    }
    _saveFavorites();
  }

  bool isFavorite(String title, String link) {
    return state.contains(FavoriteVideo(title: title, link: link));
  }
}

final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, List<FavoriteVideo>>((ref) {
  return FavoritesNotifier();
});
