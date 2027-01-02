import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_shadows.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/widgets/cover_art.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../domain/models/course.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({super.key, required this.course, required this.onTap});

  final Course course;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return PressableScale(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: appColors.border),
          boxShadow: AppShadows.card(theme.brightness),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CoverArt(
                    seed: course.id,
                    color: course.color,
                    title: course.name,
                    watermarkIcon: course.icon,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  if (course.isToday)
                    Positioned(
                      top: AppSpacing.sm,
                      left: AppSpacing.sm,
                      child: const _TodayBadge(),
                    ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(4.w, AppSpacing.sm, 4.w, 2.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.cardTitle(theme.colorScheme.onSurface),
                  ),
                  SizedBox(height: 4.h),
                  _CourseMetaLine(
                    icon: Icons.sticky_note_2_outlined,
                    label: context.l10n.commonNoteCount(course.noteCount),
                  ),
                  SizedBox(height: 2.h),
                  _CourseMetaLine(
                    icon: Icons.calendar_today_rounded,
                    label:
                        course.scheduleLabel ??
                        context.l10n.homeCourseNoSchedule,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CourseMetaLine extends StatelessWidget {
  const _CourseMetaLine({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Row(
      children: [
        Icon(icon, size: 13.sp, color: appColors.textTertiary),
        SizedBox(width: 5.w),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.metadata(appColors.textSecondary),
          ),
        ),
      ],
    );
  }
}

class _TodayBadge extends StatelessWidget {
  const _TodayBadge();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 3.h),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        context.l10n.commonToday,
        style: AppTextStyles.metadata(
          theme.colorScheme.onSurface,
        ).copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}
