// ignore_for_file: avoid_print

/// File Service — handles local file picking and upload to server.
/// Currently stubs out the network call; replace uploadFile() body
/// once the Django /api/upload/ endpoint is ready.
///
/// Dependencies to add to pubspec.yaml:
///   file_picker: ^6.1.1
///   http: ^1.2.0
class FileService {
  /// Pick a file from the device.
  /// Returns null if the user cancelled.
  static Future<({String name, String path})?> pickFile() async {
    // TODO: uncomment after adding file_picker to pubspec.yaml
    //
    // final result = await FilePicker.platform.pickFiles(
    //   type: FileType.any,
    //   allowMultiple: false,
    // );
    // if (result == null || result.files.isEmpty) return null;
    // final file = result.files.first;
    // return (name: file.name, path: file.path!);

    // ── Mock ──────────────────────────────────────────────
    await Future.delayed(const Duration(milliseconds: 300));
    return (name: 'my_solution.dart', path: '/mock/path/my_solution.dart');
  }

  /// Upload a local file to the server.
  /// Returns the remote URL on success.
  static Future<String> uploadFile(String localPath, String fileName) async {
    // TODO: uncomment after adding http + file_picker to pubspec.yaml
    //
    // final uri = Uri.parse('http://10.0.2.2:8000/api/upload/');
    // final request = http.MultipartRequest('POST', uri)
    //   ..headers['Authorization'] = 'Bearer $token'
    //   ..files.add(await http.MultipartFile.fromPath('file', localPath));
    // final response = await request.send();
    // final body = await response.stream.bytesToString();
    // final data = jsonDecode(body);
    // return data['url'] as String;

    // ── Mock ──────────────────────────────────────────────
    await Future.delayed(const Duration(milliseconds: 1000));
    print('Mock upload: $localPath → $fileName');
    return 'https://mock-storage.example.com/files/$fileName';
  }

  /// Return a human-readable file size string.
  static String formatSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  /// Derive an icon name from a file extension.
  static String extensionLabel(String fileName) {
    final ext = fileName.split('.').last.toUpperCase();
    return ext;
  }
}