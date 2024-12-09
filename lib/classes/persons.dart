import 'package:qodwa/classes/stories.dart';

///TODO: add story of death

class Person {
  final String id;
  final String name;
  final String lineage;
  final List<Story> stories;
  final String death;
  final String children;
  final String description;

  Person( {
    required this.id,
    required this.name,
    required this.lineage,
    required this.stories,
    required this.death,
    required this.children,
    required this.description,
  });

  factory Person.fromMap(Map<String, dynamic> map) {
    var storyList = map['stories'] as List;
    List<Story> stories =
        storyList.map((storyMap) => Story.fromMap(storyMap)).toList();

    return Person(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      lineage: map['lineage'] ?? '',
      stories: stories,
      death: map['death']?? '',
      children: map['children']?? '',
      description: map['description'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'lineage': lineage,
      'stories': stories.map((story) => story.toMap()).toList(),
      'death': death,
      'children': children,
      'description':description,
    };
  }
}
