import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../domain/models/course.dart';
import 'course_card.dart';

class CoursesSection extends StatelessWidget {
  const CoursesSection({
    super.key,
    required this.courses,
    required this.onCourseTap,
    required this.onAddCourse,
    this.onSeeAll,
  });

  final List<Course> courses;
  final ValueChanged<Course> onCourseTap;
  final VoidCallback onAddCourse;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    if (courses.isEmpty) {
      return _CoursesSectionFrame(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
          child: _EmptyCoursesCard(onAddCourse: onAddCourse),
        ),
      );
    }

    return _CoursesSectionFrame(
      onSeeAll: onSeeAll,
      child: _CourseCarousel(
        itemCount: courses.length + 1,
        itemBuilder: (context, index) {
          if (index == courses.length) {
            return _AddCourseCard(onTap: onAddCourse);
          }
          return CourseCard(
            course: courses[index],
            onTap: () => onCourseTap(courses[index]),
          );
        },
      ),
    );
  }
}

class CoursesSectionSkeleton extends StatelessWidget {
  const CoursesSectionSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return _CoursesSectionFrame(
      child: _CourseCarousel(
        itemCount: 3,
        scrollable: false,
        itemBuilder: (_, _) =>
            SkeletonBox(borderRadius: BorderRadius.circular(AppRadius.lg)),
      ),
    );
  }
}

class _CoursesSectionFrame extends StatelessWidget {
  const _CoursesSectionFrame({required this.child, this.onSeeAll});

  final Widget child;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
          child: SectionHeader(
            title: context.l10n.homeCoursesTitle,
            actionLabel: onSeeAll == null ? null : context.l10n.commonSeeAll,
            onActionTap: onSeeAll,
          ),
        ),
        SizedBox(height: AppSpacing.md),
        child,
      ],
    );
  }
}

class _CourseCarousel extends StatelessWidget {
  const _CourseCarousel({
    required this.itemCount,
    required this.itemBuilder,
    this.scrollable = true,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 196.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        physics: scrollable ? null : const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
        itemCount: itemCount,
        separatorBuilder: (_, _) => SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) =>
            SizedBox(width: 148.w, child: itemBuilder(context, index)),
      ),
    );
  }
}

class _AddCourseCard extends StatelessWidget {
  const _AddCourseCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return PressableScale(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: primary.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: primary.withValues(alpha: 0.3), width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 44.w,
              height: 44.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: primary.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.add_rounded, size: 24.sp, color: primary),
            ),
            SizedBox(height: AppSpacing.sm),
            Text(
              context.l10n.homeAddCourse,
              style: AppTextStyles.cardTitle(primary),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyCoursesCard extends StatelessWidget {
  const _EmptyCoursesCard({required this.onAddCourse});

  final VoidCallback onAddCourse;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 48.w,
            height: 48.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Icon(
              Icons.menu_book_rounded,
              size: 24.sp,
              color: theme.colorScheme.primary,
            ),
          ),
          SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.homeNoCoursesTitle,
                  style: AppTextStyles.cardTitle(theme.colorScheme.onSurface),
                ),
                SizedBox(height: 2.h),
                Text(
                  context.l10n.homeNoCoursesSubtitle,
                  style: AppTextStyles.metadata(appColors.textSecondary),
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.sm),
          FilledButton(
            onPressed: onAddCourse,
            child: Text(context.l10n.commonAdd),
          ),
        ],
      ),
    );
  }
}
