import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/widgets/cover_art.dart';
import '../mappers/course_icon_mapper.dart';

class CoursePreviewCard extends StatelessWidget {
  const CoursePreviewCard({
    super.key,
    required this.name,
    required this.instructor,
    required this.days,
    required this.credit,
    required this.weeklyHours,
  });

  final String name;
  final String instructor;
  final List<String> days;
  final int credit;
  final int weeklyHours;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final onPrimary = theme.colorScheme.onPrimary;
    final title = name.isEmpty ? 'Ders adı' : name;
    final details = [
      if (days.isNotEmpty) days.join(', '),
      if (weeklyHours > 0) '$weeklyHours saat/hafta',
      if (credit > 0) '$credit kredi',
    ];

    return Container(
      height: 150.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: [
          BoxShadow(
            color: primary.withValues(alpha: 0.3),
            blurRadius: 20.r,
            offset: Offset(0, 8.h),
          ),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CoverArt(
            seed: 'course-preview',
            color: primary,
            title: title,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            showBadge: false,
          ),
          Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) => RotationTransition(
                    turns: Tween(begin: 0.75, end: 1.0).animate(animation),
                    child: ScaleTransition(scale: animation, child: child),
                  ),
                  child: _PreviewIcon(
                    key: ValueKey(courseIconFor(name)),
                    icon: courseIconFor(name),
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.sectionTitle(onPrimary),
                      ),
                      if (instructor.isNotEmpty) ...[
                        SizedBox(height: 2.h),
                        Text(
                          instructor,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.body(
                            onPrimary.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                      SizedBox(height: AppSpacing.sm),
                      Text(
                        details.isEmpty
                            ? 'Bilgileri doldurdukça kartın şekillenecek'
                            : details.join('  ·  '),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.metadata(
                          onPrimary.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PreviewIcon extends StatelessWidget {
  const _PreviewIcon({super.key, required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final onPrimary = Theme.of(context).colorScheme.onPrimary;

    return Container(
      width: 60.w,
      height: 60.w,
      decoration: BoxDecoration(
        color: onPrimary.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: onPrimary.withValues(alpha: 0.45)),
      ),
      child: Icon(icon, size: 30.sp, color: onPrimary),
    );
  }
}
