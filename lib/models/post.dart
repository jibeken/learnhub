class Post {
  final int id;
  final String type; // 'assignment', 'announcement', 'material'
  final String title;
  final String content;
  final String authorName;
  final DateTime createdAt;
  final DateTime? dueDate;
  final int? points;
  final List<Comment> comments;

  Post({
    required this.id,
    required this.type,
    required this.title,
    required this.content,
    required this.authorName,
    required this.createdAt,
    this.dueDate,
    this.points,
    this.comments = const [],
  });

  bool get isAssignment => type == 'assignment';

  String get timeAgo {
    final diff = DateTime.now().difference(createdAt);
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    if (diff.inHours < 24) return '${diff.inHours} hours ago';
    return '${diff.inDays} days ago';
  }

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      type: json['type'] ?? 'announcement',
      title: json['title'],
      content: json['content'],
      authorName: json['author_name'],
      createdAt: DateTime.parse(json['created_at']),
      dueDate:
          json['due_date'] != null ? DateTime.parse(json['due_date']) : null,
      points: json['points'],
      comments: (json['comments'] as List<dynamic>?)
              ?.map((c) => Comment.fromJson(c))
              .toList() ??
          [],
    );
  }
}

class Comment {
  final int id;
  final String authorName;
  final String content;
  final DateTime createdAt;
  final bool isTeacher;

  Comment({
    required this.id,
    required this.authorName,
    required this.content,
    required this.createdAt,
    this.isTeacher = false,
  });

  String get timeAgo {
    final diff = DateTime.now().difference(createdAt);
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    if (diff.inHours < 24) return '${diff.inHours} hours ago';
    return '${diff.inDays} days ago';
  }

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id'],
      authorName: json['author_name'],
      content: json['content'],
      createdAt: DateTime.parse(json['created_at']),
      isTeacher: json['is_teacher'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'author_name': authorName,
      'content': content,
      'created_at': createdAt.toIso8601String(),
      'is_teacher': isTeacher,
    };
  }
}