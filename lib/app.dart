import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'pages/login_page.dart';

class ThemeNotifier extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.system; // по умолчанию следует системе

  ThemeMode get mode => _mode;
  bool get isDark => _mode == ThemeMode.dark;

  void toggle() {
    _mode = _mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setMode(ThemeMode mode) {
    _mode = mode;
    notifyListeners();
  }
}

final themeNotifier = ThemeNotifier();
class LearnHubApp extends StatefulWidget {
  const LearnHubApp({super.key});

  @override
  State<LearnHubApp> createState() => _LearnHubAppState();
}

class _LearnHubAppState extends State<LearnHubApp> {
  @override
  void initState() {
    super.initState();
    themeNotifier.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LearnHub',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeNotifier.mode, // system / light / dark
      home: const LoginPage(),
    );
  }
}