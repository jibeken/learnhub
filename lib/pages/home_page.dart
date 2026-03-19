import 'package:flutter/material.dart';
import '../app.dart';
import '../core/theme.dart';
import '../models/course.dart';
import '../services/api_service.dart';
import '../widgets/bottom_navbar.dart';
import '../widgets/course_card.dart';
import 'course_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentTab = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.bgSecondary,
      body: IndexedStack(
        index: _currentTab,
        children: const [_CoursesTab(), _CoursesTab(), _ProfileTab()],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentTab,
        onTap: (i) => setState(() => _currentTab = i),
      ),
    );
  }
}

class _CoursesTab extends StatefulWidget {
  const _CoursesTab();
  @override
  State<_CoursesTab> createState() => _CoursesTabState();
}

class _CoursesTabState extends State<_CoursesTab> {
  late Future<List<Course>> _coursesFuture;

  @override
  void initState() {
    super.initState();
    _coursesFuture = ApiService.getCourses();
  }

  @override
  Widget build(BuildContext context) {
    final c    = context.colors;
    final user = ApiService.currentUser;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            backgroundColor: c.bgPrimary,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            title: Text('LearnHub',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700,
                  color: c.textPrimary, letterSpacing: -0.3)),
            actions: [
              IconButton(
                icon: Icon(Icons.notifications_none_rounded, color: c.textSecondary),
                onPressed: () {},
              ),
              const SizedBox(width: 4),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(height: 1, color: c.border),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good morning${user != null ? ', ${user.name.split(' ').first}' : ''}! 👋',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700,
                        color: c.textPrimary, letterSpacing: -0.4),
                  ),
                  const SizedBox(height: 4),
                  Text('Your courses are ready.',
                    style: TextStyle(fontSize: 15, color: c.textSecondary)),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            sliver: FutureBuilder<List<Course>>(
              future: _coursesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SliverToBoxAdapter(
                    child: Center(child: Padding(
                      padding: EdgeInsets.only(top: 60),
                      child: CircularProgressIndicator(color: AppTheme.primary, strokeWidth: 2),
                    )),
                  );
                }
                if (snapshot.hasError) {
                  return SliverToBoxAdapter(child: Center(
                    child: Text('Failed to load courses.',
                      style: TextStyle(color: context.colors.textSecondary)),
                  ));
                }
                final courses = snapshot.data ?? [];
                return SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => CourseCard(
                      course: courses[index],
                      colorIndex: index,
                      onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => CoursePage(course: courses[index]))),
                    ),
                    childCount: courses.length,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab();

  @override
  Widget build(BuildContext context) {
    final c    = context.colors;
    final user = ApiService.currentUser;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: c.bgPrimary,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            title: Text('Profile',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: c.textPrimary)),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(height: 1, color: c.border),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Container(
                    width: 80, height: 80,
                    decoration: BoxDecoration(color: c.primaryLight, shape: BoxShape.circle),
                    child: const Icon(Icons.person_rounded, size: 40, color: AppTheme.primary),
                  ),
                  const SizedBox(height: 14),
                  Text(user?.name ?? 'Student',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: c.textPrimary)),
                  const SizedBox(height: 4),
                  Text(user?.email ?? '',
                    style: TextStyle(fontSize: 14, color: c.textSecondary)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: c.primaryLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      user?.role == 'teacher' ? 'Teacher' : 'Student',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.primary),
                    ),
                  ),
                  const SizedBox(height: 32),

                  Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: c.bgPrimary,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: c.border),
                    ),
                    child: ListenableBuilder(
                      listenable: themeNotifier,
                      builder: (context, _) => SwitchListTile(
                        secondary: Icon(
                          themeNotifier.isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                          color: AppTheme.primary, size: 20,
                        ),
                        title: Text('Dark mode',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: c.textPrimary)),
                        value: themeNotifier.isDark,
                        activeColor: AppTheme.primary,
                        onChanged: (_) => themeNotifier.toggle(),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),

                  _ProfileAction(icon: Icons.settings_outlined,   label: 'Settings',       onTap: () {}),
                  _ProfileAction(icon: Icons.help_outline_rounded, label: 'Help & Support', onTap: () {}),
                  _ProfileAction(
                    icon: Icons.logout_rounded,
                    label: 'Log out',
                    color: AppTheme.danger,
                    onTap: () async {
                      await ApiService.logout();
                      if (context.mounted) {
                        Navigator.pushNamedAndRemoveUntil(context, '/', (r) => false);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  const _ProfileAction({required this.icon, required this.label,
      required this.onTap, this.color = AppTheme.textPrimary});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final textColor = color == AppTheme.textPrimary ? c.textPrimary : color;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: c.bgPrimary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: c.border),
      ),
      child: ListTile(
        leading: Icon(icon, color: textColor, size: 20),
        title: Text(label,
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: textColor)),
        trailing: Icon(Icons.chevron_right_rounded, color: c.textTertiary, size: 20),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}