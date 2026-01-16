class Post {
  final int id;
  final String title;
  final String body;

  // Добавляем необязательные поля, если они понадобятся в будущем
  final String? author;
  final DateTime? createdAt;

  Post({
    required this.id,
    required this.title,
    required this.body,
    this.author,
    this.createdAt,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      author: json['author'],
      createdAt:
          json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'author': author,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}
