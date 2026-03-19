class Submission {
  final int id;
  final int postId;
  final int studentId;
  final String studentName;
  final String? fileUrl;
  final String? fileName;
  final String? comment;
  final DateTime submittedAt;
  final int? grade;
  final String? feedback;
  final String status; // 'submitted', 'graded', 'late'

  Submission({
    required this.id,
    required this.postId,
    required this.studentId,
    required this.studentName,
    this.fileUrl,
    this.fileName,
    this.comment,
    required this.submittedAt,
    this.grade,
    this.feedback,
    this.status = 'submitted',
  });

  bool get isGraded => grade != null;

  factory Submission.fromJson(Map<String, dynamic> json) {
    return Submission(
      id: json['id'],
      postId: json['post_id'],
      studentId: json['student_id'],
      studentName: json['student_name'],
      fileUrl: json['file_url'],
      fileName: json['file_name'],
      comment: json['comment'],
      submittedAt: DateTime.parse(json['submitted_at']),
      grade: json['grade'],
      feedback: json['feedback'],
      status: json['status'] ?? 'submitted',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'post_id': postId,
      'student_id': studentId,
      'student_name': studentName,
      'file_url': fileUrl,
      'file_name': fileName,
      'comment': comment,
      'submitted_at': submittedAt.toIso8601String(),
      'grade': grade,
      'feedback': feedback,
      'status': status,
    };
  }
}