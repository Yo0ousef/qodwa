class Person {
  final int id;
  final String nickname;
  final String name;
  final String lineage;
  final String looks;
  final String sons;
  final String death;
  final Map<String, dynamic> stories;
  final Map<String, dynamic> resources;

  Person({
    required this.id,
    required this.nickname,
    required this.name,
    required this.lineage,
    required this.looks,
    required this.sons,
    required this.death,
    required this.stories,
    required this.resources,
  });

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      id: (json['id'] as num).toInt(),
      nickname: json['nickname'] ?? '',
      name: json['name'] ?? '',
      lineage: json['lineage'] ?? '',
      looks: json['looks'] ?? '',
      sons: json['sons'] ?? '',
      death: json['death'] ?? '',
      stories: json['stories'] != null && json['stories'] is Map ? Map<String, dynamic>.from(json['stories']) : <String, dynamic>{},
      resources: json['resources'] != null && json['resources'] is Map ? Map<String, dynamic>.from(json['resources']) : <String, dynamic>{},
    );
  }
}
