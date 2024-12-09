class Story {
  final String title;
  final String content;

  Story({required this.title, required this.content});

  factory Story.fromMap(Map<String, dynamic> map) {
    return Story(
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