import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../domain/models/streak_day.dart';

class WeeklyStreakCard extends StatelessWidget {
  const WeeklyStreakCard({super.key, required this.streak});

  final WeeklyStreak streak;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: appColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _StreakHeader(streak: streak),
          SizedBox(height: AppSpacing.md),
          Row(
            children: [
              for (final day in streak.days)
                Expanded(child: _StreakDayCell(day: day)),
            ],
          ),
        ],
      ),
    );
  }
}

class _StreakHeader extends StatelessWidget {
  const _StreakHeader({required this.streak});

  final WeeklyStreak streak;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Row(
      children: [
        Expanded(
          child: Text(
            streak.title,
            style: AppTextStyles.cardTitle(theme.colorScheme.onSurface),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: appColors.surfaceMuted,
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: Text(
            streak.statusLabel,
            style: AppTextStyles.metadata(appColors.textSecondary),
          ),
        ),
      ],
    );
  }
}

class _StreakDayCell extends StatelessWidget {
  const _StreakDayCell({required this.day});

  final StreakDay day;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final primary = theme.colorScheme.primary;

    final Color fill = day.completed ? primary : appColors.surfaceMuted;
    final Color contentColor = day.completed
        ? Colors.white
        : appColors.textSecondary;

    return Column(
      children: [
        Text(
          day.label,
          style: AppTextStyles.metadata(
            day.isToday ? primary : appColors.textTertiary,
          ),
        ),
        SizedBox(height: 6.h),
        Container(
          width: 36.w,
          height: 36.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: fill,
            shape: BoxShape.circle,
            border: day.isToday ? Border.all(color: primary, width: 2) : null,
          ),
          child: day.completed
              ? Icon(Icons.check_rounded, size: 18.sp, color: contentColor)
              : Text(
                  '${day.dayNumber}',
                  style: AppTextStyles.metadata(contentColor),
                ),
        ),
      ],
    );
  }
}
