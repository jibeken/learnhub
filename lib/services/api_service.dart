import '../models/course.dart';
import '../models/post.dart';
import '../models/submission.dart';
import '../models/user.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:8000/api';

  static String? _token;
  static User? _currentUser;

  static final List<Course> _teacherCourses      = [];
  static final List<Course> _studentJoinedCourses = []; // ← НОВОЕ
  static final Map<int, List<Post>> _coursePosts  = {};
  static int _nextCourseId = 10;
  static int _nextPostId   = 10;

  static User? get currentUser => _currentUser;
  static bool  get isLoggedIn  => _token != null;
  static bool  get isTeacher   => _currentUser?.isTeacher ?? false;

  // Auth
  static Future<User> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));
    _token = 'mock_token_123';
    _currentUser = _mockStudent;
    return _currentUser!;
  }

  static Future<void> logout() async {
    _token = null;
    _currentUser = null;
    _studentJoinedCourses.clear(); 
    _teacherCourses.clear();
  }

  static Future<User> register({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    _token = 'mock_token_new';
    _currentUser = User(id: 99, name: name, email: email, role: role);
    _studentJoinedCourses.clear();
    _teacherCourses.clear();
    return _currentUser!;
  }

  // Courses
  static Future<List<Course>> getCourses() async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (isTeacher) {
      return List.from(_teacherCourses); // только созданные учителем
    }
    return List.from(_studentJoinedCourses); // только вступленные студентом
  }

  static Future<Course> getCourse(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final all = [..._mockCourses, ..._mockTeacherCourses, ..._teacherCourses];
    return all.firstWhere((c) => c.id == id);
  }

  static Future<Course> createCourse({
    required String title,
    required String description,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final code = _generateCode(title);
    final course = Course(
      id: _nextCourseId++,
      title: title,
      code: code,
      professor: _currentUser?.name ?? 'Teacher',
      description: description,
      memberCount: 0,
    );
    _teacherCourses.add(course);
    return course;
  }

  static String _generateCode(String title) {
    final words = title.trim().split(' ');
    String code = words.map((w) => w.isNotEmpty ? w[0].toUpperCase() : '').join();
    if (code.length < 2) code = title.substring(0, title.length.clamp(0, 4)).toUpperCase();
    code += (_nextCourseId).toString();
    return code;
  }

  // Find / Join 
  static Future<Course?> findCourseByCode(String code) async {
    await Future.delayed(const Duration(milliseconds: 500));
    try {
      return [..._mockCourses, ..._mockTeacherCourses, ..._teacherCourses]
          .firstWhere((c) => c.code.toUpperCase() == code.toUpperCase());
    } catch (_) {
      return null;
    }
  }

  static Future<void> joinCourse(int courseId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final all = [..._mockCourses, ..._mockTeacherCourses, ..._teacherCourses];
    try {
      final course = all.firstWhere((c) => c.id == courseId);
      if (!_studentJoinedCourses.any((c) => c.id == courseId)) {
        _studentJoinedCourses.add(course);
      }
    } catch (_) {}
  }

  // Feed / Posts
  static Future<List<Post>> getCourseFeed(int courseId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (_coursePosts.containsKey(courseId)) {
      return List.from(_coursePosts[courseId]!);
    }
    const mockCourseIds = [1, 2, 3, 4, 5, 6];
    if (mockCourseIds.contains(courseId)) return _mockPosts;
    return [];
  }

  static Future<Post> getPost(int postId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final allPosts = [
      ..._mockPosts,
      ..._coursePosts.values.expand((p) => p),
    ];
    return allPosts.firstWhere((p) => p.id == postId);
  }

  static Future<Post> createPost({
    required int courseId,
    required String type,
    required String title,
    required String content,
    DateTime? dueDate,
    int? points,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final post = Post(
      id: _nextPostId++,
      type: type,
      title: title,
      content: content,
      authorName: _currentUser?.name ?? 'Teacher',
      createdAt: DateTime.now(),
      dueDate: dueDate,
      points: points,
      comments: [],
    );
    _coursePosts.putIfAbsent(courseId, () => []).insert(0, post);
    return post;
  }

  static Future<Comment> addComment(int postId, String content) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return Comment(
      id: DateTime.now().millisecondsSinceEpoch,
      authorName: _currentUser?.name ?? 'You',
      content: content,
      createdAt: DateTime.now(),
      isTeacher: _currentUser?.isTeacher ?? false,
    );
  }

  // Members
  static Future<Map<String, dynamic>> getCourseMembers(int courseId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    const mockCourseIds = [1, 2, 3, 4, 5, 6];
    if (mockCourseIds.contains(courseId)) {
      return {'teacher': _mockTeacher, 'students': _mockStudents};
    }
    return {'teacher': _currentUser, 'students': <User>[]};
  }

  // Submissions 
  static Future<List<Submission>> getSubmissions(int postId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _mockSubmissions;
  }

  static Future<List<Submission>> getRecentSubmissions() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _mockSubmissions;
  }

  static Future<Submission> submitAssignment({
    required int postId,
    String? comment,
    String? fileUrl,
    String? fileName,
  }) async {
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
    await Future.delayed(const Duration(milliseconds: 400));
    final idx = _mockSubmissions.indexWhere((s) => s.id == submissionId);
    if (idx != -1) {
      _mockSubmissions[idx] = Submission(
        id: _mockSubmissions[idx].id,
        postId: _mockSubmissions[idx].postId,
        studentId: _mockSubmissions[idx].studentId,
        studentName: _mockSubmissions[idx].studentName,
        comment: _mockSubmissions[idx].comment,
        fileUrl: _mockSubmissions[idx].fileUrl,
        fileName: _mockSubmissions[idx].fileName,
        submittedAt: _mockSubmissions[idx].submittedAt,
        grade: grade,
        feedback: feedback,
        status: 'graded',
      );
    }
  }

  // ignore: unused_element
  static Map<String, String> get _authHeaders => {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_token',
      };
}

// Mock Data
final _mockStudent = User(
  id: 2, name: 'Alex Martinez',
  email: 'alex.martinez@student.edu', role: 'student',
);

final _mockTeacher = User(
  id: 1, name: 'Prof. Sarah Johnson',
  email: 'sarah.johnson@university.edu', role: 'teacher',
);

final _mockStudents = [
  User(id: 2, name: 'Alex Martinez',    email: 'alex.martinez@student.edu', role: 'student'),
  User(id: 3, name: 'Emily Chen',       email: 'emily.chen@student.edu',    role: 'student'),
  User(id: 4, name: 'Michael Brown',    email: 'michael.brown@student.edu', role: 'student'),
  User(id: 5, name: 'Sophia Rodriguez', email: 'sophia.r@student.edu',      role: 'student'),
  User(id: 6, name: 'James Wilson',     email: 'james.wilson@student.edu',  role: 'student'),
];

final _mockCourses = [
  Course(id: 1, title: 'Introduction to Computer Science', code: 'CS101',
      professor: 'Prof. Johnson', description: 'Learn the fundamentals of programming.', memberCount: 24),
  Course(id: 2, title: 'Data Structures & Algorithms', code: 'CS201',
      professor: 'Prof. Smith', description: 'Master essential data structures.', memberCount: 18),
  Course(id: 3, title: 'Web Development', code: 'WEB301',
      professor: 'Prof. Davis', description: 'Build modern web applications.', memberCount: 22),
  Course(id: 4, title: 'Database Systems', code: 'DB401',
      professor: 'Prof. Lee', description: 'Deep dive into relational databases.', memberCount: 16),
];

final _mockTeacherCourses = [
  Course(id: 5, title: 'Introduction to Computer Science', code: 'CS101',
      professor: 'Prof. Sarah Johnson', description: 'Learn the fundamentals of programming.', memberCount: 24),
  Course(id: 6, title: 'Advanced Algorithms', code: 'CS301',
      professor: 'Prof. Sarah Johnson', description: 'Deep dive into algorithm design.', memberCount: 18),
];

final _mockPosts = [
  Post(
    id: 1, type: 'assignment',
    title: 'Assignment 3: Recursion',
    content: 'Write recursive functions to solve the Tower of Hanoi problem and calculate Fibonacci numbers.',
    authorName: 'Prof. Johnson',
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
    dueDate: DateTime.now().add(const Duration(days: 5)),
    points: 100,
    comments: [
      Comment(id: 1, authorName: 'Emily Chen',
          content: 'Can we use iteration instead of recursion for the Fibonacci function?',
          createdAt: DateTime.now().subtract(const Duration(hours: 2)), isTeacher: false),
      Comment(id: 2, authorName: 'Prof. Johnson',
          content: 'Good question! Please use recursion as specified.',
          createdAt: DateTime.now().subtract(const Duration(hours: 1)), isTeacher: true),
      Comment(id: 3, authorName: 'Alex Martinez',
          content: 'Thank you! That makes sense.',
          createdAt: DateTime.now().subtract(const Duration(minutes: 30)), isTeacher: false),
    ],
  ),
  Post(id: 2, type: 'announcement', title: 'Office Hours Update',
      content: 'Office hours moved to Wednesdays 2–4 PM. See you there!',
      authorName: 'Prof. Johnson',
      createdAt: DateTime.now().subtract(const Duration(days: 7)), comments: []),
  Post(id: 3, type: 'material', title: 'Week 5 Lecture Notes',
      content: 'Uploaded slides and code examples from this week\'s lecture.',
      authorName: 'Prof. Johnson',
      createdAt: DateTime.now().subtract(const Duration(days: 7)), comments: []),
];

final _mockSubmissions = [
  Submission(id: 1, postId: 1, studentId: 3, studentName: 'Emily Chen',
      fileName: 'recursion_solution.dart',
      comment: 'I used tail recursion for optimization.',
      submittedAt: DateTime.now().subtract(const Duration(hours: 3)), status: 'submitted'),
  Submission(id: 2, postId: 1, studentId: 4, studentName: 'Michael Brown',
      fileName: 'assignment3.py',
      submittedAt: DateTime.now().subtract(const Duration(days: 1)),
      grade: 95, feedback: 'Excellent work!', status: 'graded'),
];