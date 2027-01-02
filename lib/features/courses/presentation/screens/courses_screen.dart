import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/models/course.dart';
import '../mappers/course_display_mapper.dart';
import '../providers/add_course_providers.dart';
import '../widgets/course_list_tile.dart';
import '../widgets/study_tip_card.dart';
import 'course_detail_screen.dart';
import 'add_course_screen.dart';
import '../../../notes/presentation/widgets/note_source_sheet.dart';
import '../../../../core/utils/error_messages.dart';

void _showCoursePicker(BuildContext parentContext, List<Course> courses) {
  showModalBottomSheet(
    context: parentContext,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return SafeArea(
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppRadius.lg),
            ),
          ),
          padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenPadding,
                ),
                child: Text(
                  'Hangi derse not eklemek istiyorsun?',
                  style: AppTextStyles.cardTitle(
                    Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.sm),
              ...courses.map((course) {
                return ListTile(
                  leading: Icon(course.icon, color: course.color),
                  title: Text(
                    course.name,
                    style: AppTextStyles.body(
                      Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                    NoteSourceSheet.show(
                      parentContext,
                      courseId: course.id,
                      courseName: course.name,
                    );
                  },
                );
              }),
            ],
          ),
        ),
      );
    },
  );
}

class CoursesScreen extends ConsumerStatefulWidget {
  const CoursesScreen({super.key});

  @override
  ConsumerState<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends ConsumerState<CoursesScreen> {
  String _query = '';

  void _openDetail(Course course) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => CourseDetailScreen(course: course)),
    );
  }

  List<Course> _filtered(List<Course> courses) {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return courses;
    return courses
        .where((course) => course.name.toLowerCase().contains(query))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final coursesAsync = ref.watch(myCoursesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Derslerim')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                AppSpacing.sm,
                AppSpacing.screenPadding,
                AppSpacing.sm,
              ),
              child: AppTextField(
                hintText: 'Ders ara',
                icon: Icons.search_rounded,
                clearable: true,
                textInputAction: TextInputAction.search,
                onChanged: (value) => setState(() => _query = value),
              ),
            ),
            Expanded(
              child: coursesAsync.when(
                data: (models) {
                  final all = models
                      .map((m) => toDisplayCourse(m, appColors))
                      .toList();
                  final courses = _filtered(all);

                  return ListView.separated(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.screenPadding,
                      0,
                      AppSpacing.screenPadding,
                      AppSpacing.xl,
                    ),
                    itemCount: courses.length + 1,
                    separatorBuilder: (_, _) => SizedBox(height: AppSpacing.sm),
                    itemBuilder: (context, index) {
                      if (index == courses.length) {
                        return Padding(
                          padding: EdgeInsets.only(top: AppSpacing.sm),
                          child: StudyTipCard(
                            message:
                                'Notlarını düzenli tut,\nbaşarını bir adım öne taşı!',
                            onTap: () => _showCoursePicker(context, all),
                          ),
                        );
                      }
                      final course = courses[index];
                      return CourseListTile(
                        course: course,
                        onTap: () => _openDetail(course),
                      );
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.screenPadding),
                    child: Text(
                      'Dersler yüklenemedi. ${describeError(error, context.l10n)}',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body(appColors.textSecondary),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const AddCourseScreen()));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
