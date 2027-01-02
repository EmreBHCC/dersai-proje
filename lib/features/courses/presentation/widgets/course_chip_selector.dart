import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/utils/error_messages.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../domain/models/course_model.dart';
import '../mappers/course_display_mapper.dart';
import '../providers/add_course_providers.dart';
import '../screens/add_course_screen.dart';

class CourseChipSelector extends ConsumerWidget {
  const CourseChipSelector({
    super.key,
    required this.selectedCourseId,
    required this.onSelected,
    this.label = 'Hangi derse ait?',
  });

  final String label;
  final String? selectedCourseId;
  final ValueChanged<String> onSelected;

  Future<void> _addCourse(BuildContext context, WidgetRef ref) async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const AddCourseScreen()));
    ref.invalidate(myCoursesProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appColors = context.appColors;
    final coursesAsync = ref.watch(myCoursesProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.metadata(
            appColors.textSecondary,
          ).copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: 40.h,
          child: coursesAsync.when(
            loading: () => SkeletonBox(
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            error: (error, _) => Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Dersler yüklenemedi. ${describeError(error, context.l10n)}',
                style: AppTextStyles.body(appColors.textSecondary),
              ),
            ),
            data: (courses) {
              final valid = courses.where((course) => course.id != null);
              return ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (final course in valid) ...[
                    _CourseChip(
                      course: course,
                      selected: course.id == selectedCourseId,
                      onTap: () => onSelected(course.id!),
                    ),
                    SizedBox(width: AppSpacing.sm),
                  ],
                  _AddCourseChip(onTap: () => _addCourse(context, ref)),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _CourseChip extends StatelessWidget {
  const _CourseChip({
    required this.course,
    required this.selected,
    required this.onTap,
  });

  final CourseModel course;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final color = courseColorFor(course.id!, appColors);

    return PressableScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        decoration: BoxDecoration(
          color: selected ? color : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(color: selected ? color : appColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: selected
                  ? Icon(
                      Icons.check_rounded,
                      key: const ValueKey(true),
                      size: 16.sp,
                      color: theme.colorScheme.onPrimary,
                    )
                  : Container(
                      key: const ValueKey(false),
                      width: 10.w,
                      height: 10.w,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
            ),
            SizedBox(width: 6.w),
            Text(
              course.dersAdi,
              style: AppTextStyles.buttonLabel(
                selected
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddCourseChip extends StatelessWidget {
  const _AddCourseChip({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return PressableScale(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        decoration: BoxDecoration(
          color: primary.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(color: primary.withValues(alpha: 0.4)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add_rounded, size: 16.sp, color: primary),
            SizedBox(width: 4.w),
            Text('Ders ekle', style: AppTextStyles.buttonLabel(primary)),
          ],
        ),
      ),
    );
  }
}
