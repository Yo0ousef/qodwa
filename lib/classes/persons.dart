import 'package:qodwa/classes/stories.dart';

///TODO: add story of death

class Person {
  final num id;
  final String name;
  final String lineage;
  final List<Story> stories;
  final String death;
  final String children;
  final String description;
  final String gender;

  Person({
    required this.id,
    required this.name,
    required this.lineage,
    required this.stories,
    required this.death,
    required this.children,
    required this.description,
    required this.gender,
  });

  factory Person.fromJson(json) {
    var storyList = json['stories'] as List;
    List<Story> stories =
        storyList.map((storyMap) => Story.fromMap(storyMap)).toList();

    return Person(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      lineage: json['lineage'] ?? '',
      stories: stories,
      death: json['death'] ?? '',
      children: json['children'] ?? '',
      description: json['description'] ?? '',
      gender: json['gender'] ?? '',
    );
  }

// Map<String, dynamic> toMap() {
//   return {
//     'id': id,
//     'name': name,
//     'lineage': lineage,
//     'stories': stories.map((story) => story.toMap()).toList(),
//     'death': death,
//     'children': children,
//     'description':description,
//   };
// }
}
