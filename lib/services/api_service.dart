import '../models/course.dart';
import '../models/post.dart';
import '../models/submission.dart';
import '../models/user.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:8000/api';

  // Stored session token 
  static String? _token;
  static User? _currentUser;

  static User? get currentUser => _currentUser;
  static bool get isLoggedIn => _token != null;

  static Future<User> login(String email, String password) async {
    // TODO: replace with real request
    // final res = await http.post(Uri.parse('$baseUrl/auth/login/'),
    //   headers: {'Content-Type': 'application/json'},
    //   body: jsonEncode({'email': email, 'password': password}),
    // );
    // final data = jsonDecode(res.body);
    // _token = data['token'];
    // _currentUser = User.fromJson(data['user']);

    await Future.delayed(const Duration(milliseconds: 800));
    _token = 'mock_token_123';
    _currentUser = _mockStudent;
    return _currentUser!;
  }

  static Future<void> logout() async {
    _token = null;
    _currentUser = null;
  }

  // Courses
  static Future<List<Course>> getCourses() async {
    // TODO: final res = await http.get(Uri.parse('$baseUrl/courses/'),
    //   headers: _authHeaders);
    // return (jsonDecode(res.body) as List).map(Course.fromJson).toList();

    await Future.delayed(const Duration(milliseconds: 500));
    return _mockCourses;
  }

  static Future<Course> getCourse(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockCourses.firstWhere((c) => c.id == id);
  }

  // Feed / Posts 
  static Future<List<Post>> getCourseFeed(int courseId) async {
    // TODO: '$baseUrl/courses/$courseId/posts/'
    await Future.delayed(const Duration(milliseconds: 500));
    return _mockPosts;
  }

  static Future<Post> getPost(int postId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockPosts.firstWhere((p) => p.id == postId);
  }

  static Future<Comment> addComment(int postId, String content) async {
    // TODO: POST '$baseUrl/posts/$postId/comments/'
    await Future.delayed(const Duration(milliseconds: 400));
    final comment = Comment(
      id: DateTime.now().millisecondsSinceEpoch,
      authorName: _currentUser?.name ?? 'You',
      content: content,
      createdAt: DateTime.now(),
      isTeacher: _currentUser?.isTeacher ?? false,
    );
    return comment;
  }

  // Members
  static Future<Map<String, dynamic>> getCourseMembers(int courseId) async {
    // TODO: '$baseUrl/courses/$courseId/members/'
    await Future.delayed(const Duration(milliseconds: 400));
    return {
      'teacher': _mockTeacher,
      'students': _mockStudents,
    };
  }

  // Submissions 
  static Future<List<Submission>> getSubmissions(int postId) async {
    // TODO: '$baseUrl/posts/$postId/submissions/'
    await Future.delayed(const Duration(milliseconds: 400));
    return _mockSubmissions;
  }

  static Future<Submission> submitAssignment({
    required int postId,
    String? comment,
    String? fileUrl,
    String? fileName,
  }) async {
    // TODO: POST '$baseUrl/posts/$postId/submit/'
    await Future.delayed(const Duration(milliseconds: 600));
    return Submission(
      id: DateTime.now().millisecondsSinceEpoch,
      postId: postId,
      studentId: _currentUser?.id ?? 1,
      studentName: _currentUser?.name ?? 'Student',
      comment: comment,
      fileUrl: fileUrl,
      fileName: fileName,
      submittedAt: DateTime.now(),
      status: 'submitted',
    );
  }

  static Future<void> gradeSubmission(
      int submissionId, int grade, String feedback) async {
    // TODO: PATCH '$baseUrl/submissions/$submissionId/'
    await Future.delayed(const Duration(milliseconds: 400));
  }

  // Headers helper
  static Map<String, String> get _authHeaders => {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_token',
      };
}

// Mock Data
final _mockStudent = User(
  id: 2,
  name: 'Alex Martinez',
  email: 'alex.martinez@student.edu',
  role: 'student',
);

final _mockTeacher = User(
  id: 1,
  name: 'Prof. Sarah Johnson',
  email: 'sarah.johnson@university.edu',
  role: 'teacher',
);

final _mockStudents = [
  User(id: 2, name: 'Alex Martinez', email: 'alex.martinez@student.edu', role: 'student'),
  User(id: 3, name: 'Emily Chen', email: 'emily.chen@student.edu', role: 'student'),
  User(id: 4, name: 'Michael Brown', email: 'michael.brown@student.edu', role: 'student'),
  User(id: 5, name: 'Sophia Rodriguez', email: 'sophia.r@student.edu', role: 'student'),
  User(id: 6, name: 'James Wilson', email: 'james.wilson@student.edu', role: 'student'),
];

final _mockCourses = [
  Course(
    id: 1,
    title: 'Introduction to Computer Science',
    code: 'CS101',
    professor: 'Prof. Johnson',
    description: 'Learn the fundamentals of programming and computational thinking.',
    memberCount: 24,
  ),
  Course(
    id: 2,
    title: 'Data Structures & Algorithms',
    code: 'CS201',
    professor: 'Prof. Smith',
    description: 'Master essential data structures and algorithm design techniques.',
    memberCount: 18,
  ),
  Course(
    id: 3,
    title: 'Web Development',
    code: 'WEB301',
    professor: 'Prof. Davis',
    description: 'Build modern web applications using HTML, CSS, and JavaScript.',
    memberCount: 22,
  ),
  Course(
    id: 4,
    title: 'Database Systems',
    code: 'DB401',
    professor: 'Prof. Lee',
    description: 'Deep dive into relational databases and SQL.',
    memberCount: 16,
  ),
];

final _mockPosts = [
  Post(
    id: 1,
    type: 'assignment',
    title: 'Assignment 3: Recursion',
    content:
        'Write recursive functions to solve the Tower of Hanoi problem and calculate Fibonacci numbers.',
    authorName: 'Prof. Johnson',
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
    dueDate: DateTime.now().add(const Duration(days: 5)),
    points: 100,
    comments: [
      Comment(
        id: 1,
        authorName: 'Emily Chen',
        content: 'Can we use iteration instead of recursion for the Fibonacci function?',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        isTeacher: false,
      ),
      Comment(
        id: 2,
        authorName: 'Prof. Johnson',
        content: "Good question! For this assignment, please use recursion as specified. We'll explore iterative solutions next week.",
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
        isTeacher: true,
      ),
      Comment(
        id: 3,
        authorName: 'Alex Martinez',
        content: 'Thank you! That makes sense.',
        createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
        isTeacher: false,
      ),
    ],
  ),
  Post(
    id: 2,
    type: 'announcement',
    title: 'Office Hours Update',
    content: 'Office hours moved to Wednesdays 2–4 PM. See you there!',
    authorName: 'Prof. Johnson',
    createdAt: DateTime.now().subtract(const Duration(days: 7)),
    comments: [],
  ),
  Post(
    id: 3,
    type: 'material',
    title: 'Week 5 Lecture Notes',
    content: 'Uploaded slides and code examples from this week\'s lecture.',
    authorName: 'Prof. Johnson',
    createdAt: DateTime.now().subtract(const Duration(days: 7)),
    comments: [],
  ),
];

final _mockSubmissions = [
  Submission(
    id: 1,
    postId: 1,
    studentId: 3,
    studentName: 'Emily Chen',
    fileName: 'recursion_solution.dart',
    comment: 'I used tail recursion for optimization.',
    submittedAt: DateTime.now().subtract(const Duration(hours: 3)),
    status: 'submitted',
  ),
  Submission(
    id: 2,
    postId: 1,
    studentId: 4,
    studentName: 'Michael Brown',
    fileName: 'assignment3.py',
    submittedAt: DateTime.now().subtract(const Duration(days: 1)),
    grade: 95,
    feedback: 'Excellent work! Clean and efficient solution.',
    status: 'graded',
  ),
];