import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/utils/turkish_date_formatter.dart';
import '../../../../core/widgets/cover_art.dart';
import '../../domain/models/course_model.dart';
import '../mappers/course_display_mapper.dart';
import '../providers/add_course_providers.dart';
import '../../../../core/utils/error_messages.dart';

class WeeklyProgramScreen extends ConsumerWidget {
  const WeeklyProgramScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coursesAsync = ref.watch(myCoursesProvider);
    final appColors = context.appColors;

    return Scaffold(
      appBar: AppBar(title: const Text('Haftalık Program')),
      body: SafeArea(
        child: coursesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(
            child: Text(
              'Dersler yüklenemedi. ${describeError(error, context.l10n)}',
              style: AppTextStyles.body(appColors.textSecondary),
            ),
          ),
          data: (courses) => _ProgramList(courses: courses),
        ),
      ),
    );
  }
}

class _ProgramList extends StatelessWidget {
  const _ProgramList({required this.courses});

  final List<CourseModel> courses;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final monday = today.subtract(Duration(days: today.weekday - 1));
    final days = [
      for (var index = 0; index < 7; index++) monday.add(Duration(days: index)),
    ];
    final unscheduled = courses
        .where((course) => !days.any(course.isHeldOn))
        .toList();

    return ListView(
      padding: EdgeInsets.all(AppSpacing.screenPadding),
      children: [
        for (final day in days)
          _DaySection(
            day: day,
            isToday: day == today,
            courses: courses.where((course) => course.isHeldOn(day)).toList(),
          ),
        if (unscheduled.isNotEmpty)
          _DaySection(
            title: 'Günü belirtilmemiş',
            isToday: false,
            courses: unscheduled,
          ),
      ],
    );
  }
}

class _DaySection extends StatelessWidget {
  const _DaySection({
    required this.courses,
    required this.isToday,
    this.day,
    this.title,
  });

  final DateTime? day;
  final String? title;
  final bool isToday;
  final List<CourseModel> courses;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final heading = title ?? TurkishDateFormatter.weekdayName(day!);

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                heading,
                style: AppTextStyles.cardTitle(
                  isToday
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurface,
                ),
              ),
              if (isToday) ...[
                SizedBox(width: AppSpacing.sm),
                Text(
                  'Bugün',
                  style: AppTextStyles.metadata(theme.colorScheme.primary),
                ),
              ],
            ],
          ),
          SizedBox(height: AppSpacing.sm),
          if (courses.isEmpty)
            Text('Ders yok', style: AppTextStyles.body(appColors.textTertiary))
          else
            for (final course in courses) _ProgramTile(course: course),
        ],
      ),
    );
  }
}

class _ProgramTile extends StatelessWidget {
  const _ProgramTile({required this.course});

  final CourseModel course;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final details = [
      if (course.derslik != null && course.derslik!.isNotEmpty) course.derslik!,
      if (course.dersHocasi != null && course.dersHocasi!.isNotEmpty)
        course.dersHocasi!,
      if (course.haftalikSaat != null) '${course.haftalikSaat} saat',
    ].join(' · ');

    return Container(
      margin: EdgeInsets.only(bottom: AppSpacing.sm),
      padding: EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: appColors.border),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 48.w,
            height: 48.w,
            child: CoverArt(
              seed: course.id ?? course.dersAdi,
              color: courseColorFor(course.id ?? course.dersAdi, appColors),
              title: course.dersAdi,
              labelSize: 16,
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
          ),
          SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.dersAdi,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.cardTitle(theme.colorScheme.onSurface),
                ),
                if (details.isNotEmpty)
                  Text(
                    details,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.metadata(appColors.textSecondary),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
