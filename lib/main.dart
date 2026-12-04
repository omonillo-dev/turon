import 'package:material_ui/material_ui.dart';
import 'models/course.dart';
import 'screens/analytics_screen.dart';
import 'screens/courses_screen.dart';
import 'screens/overview_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/video_lesson_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/floating_nav_bar.dart';
import 'widgets/iphone_frame.dart';

void main() {
  runApp(const LinguaProApp());
}

class LinguaProApp extends StatelessWidget {
  const LinguaProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LinguaPro - Vocational Language Learning',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const IPhone15ProMaxFrame(
        child: MainNavigationShell(),
      ),
    );
  }
}

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _currentTabIndex = 0;
  CourseModel? _selectedCourseForPlayer;

  void _navigateToTab(int index) {
    setState(() {
      _currentTabIndex = index;
      _selectedCourseForPlayer = null; // Return to tab view if viewing player
    });
  }

  void _openCoursePlayer(CourseModel course) {
    setState(() {
      _selectedCourseForPlayer = course;
    });
  }

  void _closeCoursePlayer() {
    setState(() {
      _selectedCourseForPlayer = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    // If a course is selected for viewing video, display VideoLessonScreen
    if (_selectedCourseForPlayer != null) {
      return VideoLessonScreen(
        course: _selectedCourseForPlayer!,
        onBack: _closeCoursePlayer,
      );
    }

    final List<Widget> screens = [
      OverviewScreen(
        onSelectCourse: _openCoursePlayer,
        onNavigateTab: _navigateToTab,
      ),
      CoursesScreen(
        onSelectCourse: _openCoursePlayer,
      ),
      const AnalyticsScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Current Screen Body
          IndexedStack(
            index: _currentTabIndex,
            children: screens,
          ),

          // Floating Navigation Bar (Matches inspiration design in screenshots)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: FloatingNavBar(
              currentIndex: _currentTabIndex,
              onTap: _navigateToTab,
            ),
          ),
        ],
      ),
    );
  }
}
