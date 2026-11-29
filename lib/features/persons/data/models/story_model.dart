import 'package:qodwaa/features/persons/domain/entities/story.dart';

class StoryModel extends Story {
  const StoryModel({
    required super.title,
    required super.content,
  });

  factory StoryModel.fromMap(Map<String, dynamic> map) {
    return StoryModel(
      title: map['title'] ?? '',
      content: map['content'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'content': content,
    };
  }
}
