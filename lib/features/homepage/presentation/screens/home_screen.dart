import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../../app_tour/presentation/constants/app_tour_targets.dart';
import '../../../courses/presentation/providers/add_course_providers.dart';
import '../../../exams/presentation/providers/add_exam_providers.dart';
import '../../../notes/presentation/providers/note_providers.dart';
import '../providers/homepage_providers.dart';
import '../widgets/home_overview_card.dart';
import '../widgets/home_quick_access.dart';
import '../widgets/homepage_courses.dart';
import '../widgets/homepage_header.dart';
import '../widgets/homepage_recent_notes.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(noteCountsByCourseProvider);
    await Future.wait<Object?>([
      ref.refresh(recentNoteRowsProvider.future),
      ref.refresh(myCoursesProvider.future),
      ref.refresh(myExamsProvider.future),
    ]);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final greeting = ref.watch(greetingProvider);
    final userFirstName = ref.watch(userFirstNameProvider);
    final todaysSubtitle = ref.watch(todaysCoursesSubtitleProvider);
    final horizontal = EdgeInsets.symmetric(
      horizontal: AppSpacing.screenPadding,
    );

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () => _refresh(ref),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              _AnimatedSliver(
                index: 0,
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  AppSpacing.sm,
                  AppSpacing.screenPadding,
                  AppSpacing.md,
                ),
                child: HomepageHeader(
                  greeting: greeting,
                  userFirstName: userFirstName,
                  subtitle: todaysSubtitle,
                ),
              ),
              _AnimatedSliver(
                index: 1,
                padding: horizontal,
                child: HomeOverviewCard(key: AppTourTargets.summary),
              ),
              _AnimatedSliver(
                index: 2,
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  AppSpacing.lg,
                  AppSpacing.screenPadding,
                  0,
                ),
                child: const HomeQuickAccess(),
              ),
              _AnimatedSliver(
                index: 3,
                padding: EdgeInsets.only(top: AppSpacing.lg),
                child: const HomepageRecentNotes(),
              ),
              _AnimatedSliver(
                index: 4,
                padding: EdgeInsets.only(
                  top: AppSpacing.lg,
                  bottom: AppSpacing.xl,
                ),
                child: const HomepageCourses(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedSliver extends StatelessWidget {
  const _AnimatedSliver({
    required this.index,
    required this.child,
    this.padding = EdgeInsets.zero,
  });

  final int index;
  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: padding,
      sliver: SliverToBoxAdapter(
        child: FadeSlideIn(delay: FadeSlideIn.staggered(index), child: child),
      ),
    );
  }
}
