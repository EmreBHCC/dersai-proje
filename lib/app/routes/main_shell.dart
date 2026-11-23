import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/app_bottom_navigation_bar.dart';
import '../../features/courses/presentation/providers/add_course_providers.dart';
import '../../features/courses/presentation/screens/courses_screen.dart';
import '../../features/exams/presentation/providers/add_exam_providers.dart';
import '../../features/exams/presentation/screens/exams_screen.dart';
import '../../features/homepage/presentation/providers/latest_notes_provider.dart';
import '../../features/homepage/presentation/screens/home_screen.dart';
import '../../features/profile/presentation/providers/profile_providers.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';

class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  int _index = 0;

  static const List<AppBottomNavItem> _navItems = [
    AppBottomNavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      label: 'Anasayfa',
    ),
    AppBottomNavItem(
      icon: Icons.event_note_outlined,
      activeIcon: Icons.event_note_rounded,
      label: 'Sınavlarım',
    ),
    AppBottomNavItem(
      icon: Icons.menu_book_outlined,
      activeIcon: Icons.menu_book_rounded,
      label: 'Dersler',
    ),
    AppBottomNavItem(
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
      label: 'Profil',
    ),
  ];

  static const List<Widget> _tabs = [
    HomeScreen(),
    ExamsScreen(),
    CoursesScreen(),
    ProfileScreen(),
  ];

  void _onSelected(int index) {
    if (index == _index) return;

    // Sekmeler hafızada tutulduğu için, her girişte taze veri çekilsin.
    if (index == 0) {
      ref.invalidate(latestNotesProvider);
    } else if (index == 1) {
      ref.invalidate(myExamsProvider);
    } else if (index == 2) {
      ref.invalidate(myCoursesProvider);
    } else if (index == 3) {
      ref.invalidate(userProfileProvider);
      ref.invalidate(weeklyStreakProvider);
      ref.invalidate(subjectDistributionProvider);
    }

    setState(() => _index = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _tabs),
      bottomNavigationBar: AppBottomNavigationBar(
        items: _navItems,
        currentIndex: _index,
        onItemSelected: _onSelected,
      ),
    );
  }
}