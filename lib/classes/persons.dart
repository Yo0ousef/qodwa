import 'package:qodwa/classes/stories.dart';

///TODO: add story of death

class Person {
  final num id;
  final String nickname;
  final String name;
  final String lineage;
  final List<Story> stories;
  final String death;
  final String children;
  final String description;
  final String gender;
  final String resources;

  Person( {
    required this.id,
    required this.nickname,
    required this.name,
    required this.lineage,
    required this.stories,
    required this.death,
    required this.children,
    required this.description,
    required this.gender,
    required this.resources,
  });

  factory Person.fromJson(json) {
    var storyList = json['stories'] as List;
    List<Story> stories =
        storyList.map((storyMap) => Story.fromMap(storyMap)).toList();

    return Person(
      id: json['id'] ?? '',
      nickname: json['nickname']??'',
      name: json['name'] ?? '',
      lineage: json['lineage'] ?? '',
      stories: stories,
      death: json['death'] ?? '',
      children: json['children'] ?? '',
      description: json['description'] ?? '',
      gender: json['gender'] ?? '',
      resources: json['resources'] ??'',
    );
  }

}
