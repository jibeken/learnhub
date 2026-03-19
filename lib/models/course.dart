class Course {
  final int id;
  final String title;
  final String code;
  final String professor;
  final String description;
  final int memberCount;
  final String? color;

  Course({
    required this.id,
    required this.title,
    required this.code,
    required this.professor,
    required this.description,
    this.memberCount = 0,
    this.color,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      title: json['title'],
      code: json['code'],
      professor: json['professor'],
      description: json['description'],
      memberCount: json['member_count'] ?? 0,
      color: json['color'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'code': code,
      'professor': professor,
      'description': description,
      'member_count': memberCount,
      'color': color,
    };
  }
}