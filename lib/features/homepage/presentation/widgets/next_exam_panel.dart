import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_shadows.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../exams/domain/models/exam_model.dart';
import '../mappers/exam_countdown_mapper.dart';

class NextExamPanel extends StatelessWidget {
  const NextExamPanel({
    super.key,
    required this.exam,
    required this.courseName,
    required this.onTap,
  });

  final AsyncValue<ExamModel?> exam;
  final String? Function(ExamModel exam) courseName;
  final ValueChanged<ExamModel?> onTap;

  @override
  Widget build(BuildContext context) {
    return exam.when(
      loading: () => SkeletonBox(
        height: 116.h,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      error: (_, _) => _NextExamContent(
        title: context.l10n.homeExamsLoadError,
        subtitle: context.l10n.homePullToRefresh,
        onTap: () => onTap(null),
      ),
      data: (value) {
        if (value == null) {
          return _NextExamContent(
            title: context.l10n.homeNoExamsTitle,
            subtitle: context.l10n.homeNoExamsSubtitle,
            badge: const _CountdownBadge(icon: Icons.add_rounded),
            onTap: () => onTap(null),
          );
        }
        final course = courseName(value);
        final days = daysUntil(value.tarihSaat, DateTime.now());
        return _NextExamContent(
          title: value.sinavAdi,
          subtitle: course ?? context.l10n.homeExamNoCourse,
          schedule: examScheduleLabel(value.tarihSaat, context.dates),
          badge: _CountdownBadge(label: countdownLabel(days, context.l10n)),
          onTap: () => onTap(value),
        );
      },
    );
  }
}

class _NextExamContent extends StatelessWidget {
  const _NextExamContent({
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.schedule,
    this.badge,
  });

  final String title;
  final String subtitle;
  final String? schedule;
  final Widget? badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final foreground = theme.colorScheme.onSurface;
    final labelColor = theme.colorScheme.primary;

    return PressableScale(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: appColors.border),
          boxShadow: AppShadows.card(theme.brightness),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.event_note_rounded,
                        size: 14.sp,
                        color: labelColor,
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        context.l10n.homeNextExamLabel,
                        style: AppTextStyles.metadata(labelColor).copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.sectionTitle(foreground),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.body(
                      foreground.withValues(alpha: 0.85),
                    ),
                  ),
                  if (schedule != null) ...[
                    SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Icon(
                          Icons.schedule_rounded,
                          size: 14.sp,
                          color: foreground.withValues(alpha: 0.8),
                        ),
                        SizedBox(width: 4.w),
                        Flexible(
                          child: Text(
                            schedule!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.metadata(
                              foreground.withValues(alpha: 0.85),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            if (badge != null) ...[SizedBox(width: AppSpacing.sm), badge!],
          ],
        ),
      ),
    );
  }
}

class _CountdownBadge extends StatelessWidget {
  const _CountdownBadge({this.label, this.icon});

  final String? label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final foreground = Theme.of(context).colorScheme.primary;

    return Container(
      width: 68.w,
      height: 68.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: foreground.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: foreground.withValues(alpha: 0.3)),
      ),
      child: icon != null
          ? Icon(icon, size: 30.sp, color: foreground)
          : Padding(
              padding: EdgeInsets.all(4.w),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label ?? '',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.cardTitle(
                    foreground,
                  ).copyWith(fontWeight: FontWeight.w800),
                ),
              ),
            ),
    );
  }
}
