import 'package:qodwaa/features/persons/domain/entities/person.dart';

class PersonModel extends Person {
  const PersonModel({
    required super.id,
    required super.nickname,
    required super.name,
    required super.lineage,
    required super.looks,
    required super.sons,
    required super.death,
    required super.nameUi,
    required super.stories,
    required super.resources,
    required super.videos,
  });

  factory PersonModel.fromJson(Map<String, dynamic> json) {
    return PersonModel(
      id: (json['id'] as num).toInt(),
      nickname: json['nickname'] ?? '',
      name: json['name'] ?? '',
      nameUi: json['name_ui'] ?? json['nameUi'] ?? '',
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
      'name_ui': nameUi,
      'stories': stories,
      'resources': resources,
      'videos': videos,
    };
  }

  factory PersonModel.fromEntity(Person person) {
    return PersonModel(
      id: person.id,
      nickname: person.nickname,
      name: person.name,
      lineage: person.lineage,
      looks: person.looks,
      sons: person.sons,
      death: person.death,
      nameUi: person.nameUi,
      stories: person.stories,
      resources: person.resources,
      videos: person.videos,
    );
  }
}

