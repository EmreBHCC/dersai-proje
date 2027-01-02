import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/routes/shell_tab_provider.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/utils/error_messages.dart';
import '../../../courses/domain/models/course_model.dart';
import '../../../courses/presentation/mappers/course_display_mapper.dart';
import '../../../courses/presentation/providers/add_course_providers.dart';
import '../../../courses/presentation/screens/add_course_screen.dart';
import '../../../courses/presentation/screens/course_detail_screen.dart';
import '../../../notes/presentation/providers/note_providers.dart';
import '../mappers/homepage_course_mapper.dart';
import 'courses_section.dart';

class HomepageCourses extends ConsumerWidget {
  const HomepageCourses({super.key});

  void _openDetail(BuildContext context, CourseModel model) {
    final course = toDisplayCourse(model, context.appColors);
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => CourseDetailScreen(course: course)),
    );
  }

  Future<void> _openAddCourse(BuildContext context, WidgetRef ref) async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const AddCourseScreen()));
    ref.invalidate(myCoursesProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coursesAsync = ref.watch(myCoursesProvider);
    final noteCounts = ref.watch(noteCountsByCourseProvider).valueOrNull ?? {};
    final appColors = context.appColors;

    return coursesAsync.when(
      data: (models) => CoursesSection(
        courses: toHomepageCourses(
          models,
          noteCounts,
          appColors,
          context.dates,
          DateTime.now(),
        ),
        onAddCourse: () => _openAddCourse(context, ref),
        onSeeAll: () =>
            ref.read(shellTabRequestProvider.notifier).open(ShellTab.courses),
        onCourseTap: (course) {
          final model = models.firstWhere(
            (candidate) => (candidate.id ?? candidate.dersAdi) == course.id,
          );
          _openDetail(context, model);
        },
      ),
      loading: () => const CoursesSectionSkeleton(),
      error: (error, _) => Padding(
        padding: EdgeInsets.all(AppSpacing.screenPadding),
        child: Text(
          context.l10n.homeCoursesLoadError(describeError(error, context.l10n)),
          textAlign: TextAlign.center,
          style: AppTextStyles.body(appColors.textSecondary),
        ),
      ),
    );
  }
}
