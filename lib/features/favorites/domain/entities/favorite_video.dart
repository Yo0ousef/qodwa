class FavoriteVideo {
  final String title;
  final String link;

  const FavoriteVideo({
    required this.title,
    required this.link,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FavoriteVideo &&
          title == other.title &&
          link == other.link;

  @override
  int get hashCode => title.hashCode ^ link.hashCode;
}
