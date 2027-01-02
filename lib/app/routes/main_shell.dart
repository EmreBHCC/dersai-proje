import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/extensions/l10n_extension.dart';
import '../../core/widgets/app_bottom_navigation_bar.dart';
import '../../features/app_tour/presentation/constants/app_tour_steps.dart';
import '../../features/app_tour/presentation/constants/app_tour_targets.dart';
import '../../features/app_tour/presentation/providers/app_tour_providers.dart';
import '../../features/app_tour/presentation/widgets/app_tour_overlay.dart';
import '../../features/courses/presentation/providers/add_course_providers.dart';
import '../../features/courses/presentation/screens/courses_screen.dart';
import '../../features/exams/presentation/providers/add_exam_providers.dart';
import '../../features/exams/presentation/providers/exam_reminder_providers.dart';
import '../../features/exams/presentation/screens/exams_screen.dart';
import '../../features/homepage/presentation/screens/home_screen.dart';
import '../../features/notes/presentation/providers/note_library_providers.dart';
import '../../features/notes/presentation/providers/note_providers.dart';
import '../../features/notes/presentation/screens/notes_screen.dart';
import '../../features/profile/presentation/providers/profile_goal_providers.dart';
import '../../features/profile/presentation/providers/profile_providers.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../l10n/app_localizations.dart';
import 'shell_tab_provider.dart';

class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  int _index = 0;
  bool _tourRunning = false;

  List<AppBottomNavItem> _navItems(AppLocalizations l10n) => [
    AppBottomNavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      label: l10n.navHome,
    ),
    AppBottomNavItem(
      icon: Icons.sticky_note_2_outlined,
      activeIcon: Icons.sticky_note_2_rounded,
      label: l10n.navNotes,
      targetKey: AppTourTargets.notesTab,
    ),
    AppBottomNavItem(
      icon: Icons.event_note_outlined,
      activeIcon: Icons.event_note_rounded,
      label: l10n.navExams,
      targetKey: AppTourTargets.examsTab,
    ),
    AppBottomNavItem(
      icon: Icons.menu_book_outlined,
      activeIcon: Icons.menu_book_rounded,
      label: l10n.navCourses,
      targetKey: AppTourTargets.coursesTab,
    ),
    AppBottomNavItem(
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
      label: l10n.navProfile,
      targetKey: AppTourTargets.profileTab,
    ),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!ref.read(appTourCompletedProvider)) _startTour();
    });
  }

  Future<void> _waitForHomeContent() async {
    try {
      await Future.wait<Object?>([
        ref.read(recentNoteRowsProvider.future),
        ref.read(myCoursesProvider.future),
        ref.read(myExamsProvider.future),
      ]).timeout(const Duration(seconds: 4));
    } on Object {
      return;
    }
  }

  Future<void> _startTour() async {
    if (_tourRunning) return;
    _tourRunning = true;
    if (_index != 0) setState(() => _index = 0);
    await _waitForHomeContent();
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) {
      _tourRunning = false;
      return;
    }
    await AppTourOverlay.show(context, AppTourSteps.all);
    _tourRunning = false;
    await ref.read(appTourCompletedProvider.notifier).markCompleted();
  }

  static const List<Widget> _tabs = [
    HomeScreen(),
    NotesScreen(),
    ExamsScreen(),
    CoursesScreen(),
    ProfileScreen(),
  ];

  void _refreshTab(int index) {
    switch (index) {
      case 0:
        ref.invalidate(recentNoteRowsProvider);
        ref.invalidate(noteCountsByCourseProvider);
      case 1:
        ref.invalidate(allNotesProvider);
      case 2:
        ref.invalidate(myExamsProvider);
      case 3:
        ref.invalidate(myCoursesProvider);
      case 4:
        ref.invalidate(userProfileProvider);
        ref.invalidate(weeklyStreakProvider);
        ref.invalidate(weeklyNoteDatesProvider);
        ref.invalidate(noteTypesProvider);
        ref.invalidate(subjectDistributionProvider);
    }
  }

  void _onSelected(int index) {
    if (index == _index) return;
    _refreshTab(index);
    setState(() => _index = index);
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(examReminderSyncProvider);
    ref.listen(appTourReplayRequestProvider, (_, _) => _startTour());
    ref.listen(shellTabRequestProvider, (_, tab) {
      if (tab != null) _onSelected(tab.index);
    });

    return Scaffold(
      body: IndexedStack(index: _index, children: _tabs),
      bottomNavigationBar: AppBottomNavigationBar(
        items: _navItems(context.l10n),
        currentIndex: _index,
        onItemSelected: _onSelected,
      ),
    );
  }
}
