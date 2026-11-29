import 'package:qodwaa/features/favorites/domain/entities/favorite_video.dart';

class FavoriteVideoModel extends FavoriteVideo {
  const FavoriteVideoModel({
    required super.title,
    required super.link,
  });

  factory FavoriteVideoModel.fromJson(Map<String, dynamic> json) {
    return FavoriteVideoModel(
      title: json['title'] ?? '',
      link: json['link'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'link': link,
      };

  factory FavoriteVideoModel.fromEntity(FavoriteVideo entity) {
    return FavoriteVideoModel(
      title: entity.title,
      link: entity.link,
    );
  }
}
