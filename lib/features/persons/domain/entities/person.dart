class Person {
  final int id;
  final String nickname;
  final String name;
  final String lineage;
  final String looks;
  final String sons;
  final String death;
  final String nameUi;
  final Map<String, dynamic> stories;
  final Map<String, dynamic> resources;
  final Map<String, dynamic> videos;

  const Person({
    required this.id,
    required this.nickname,
    required this.name,
    required this.lineage,
    required this.looks,
    required this.sons,
    required this.death,
    required this.nameUi,
    required this.stories,
    required this.resources,
    required this.videos,
  });
}
