class Person {
  final int id;
  final String nickname;
  final String name;
  final String lineage;
  final String looks;
  final String sons;
  final String death;
  final String name_ui;
  final Map<String, dynamic> stories;
  final Map<String, dynamic> resources;
  final Map<String, dynamic> videos;

  Person(
      {required this.id,
      required this.nickname,
      required this.name,
      required this.lineage,
      required this.looks,
      required this.sons,
      required this.death,
      required this.name_ui,
      required this.stories,
      required this.resources,
      required this.videos});

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      id: (json['id'] as num).toInt(),
      nickname: json['nickname'] ?? '',
      name: json['name'] ?? '',
      name_ui: json['name_ui'] ?? '',
      lineage: json['lineage'] ?? '',
      looks: json['looks'] ?? '',
      sons: json['sons'] ?? '',
      death: json['death'] ?? '',
      stories: json['stories'] != null && json['stories'] is Map
          ? Map<String, dynamic>.from(json['stories'])
          : <String, dynamic>{},
      resources: json['resources'] != null && json['resources'] is Map
          ? Map<String, dynamic>.from(json['resources'])
          : <String, dynamic>{},
      videos: json['videos'] != null && json['videos'] is Map
          ? Map<String, dynamic>.from(json['videos'])
          : <String, dynamic>{},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nickname': nickname,
      'name': name,
      'lineage': lineage,
      'looks': looks,
      'sons': sons,
      'death': death,
      'name_ui': name_ui,
      'stories': stories,
      'resources': resources,
      'videos': videos,
    };
  }
}
