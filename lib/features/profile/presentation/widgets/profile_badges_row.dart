import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../domain/models/profile_badge.dart';

class ProfileBadgesRow extends StatelessWidget {
  const ProfileBadgesRow({super.key, required this.badges});

  final List<ProfileBadge> badges;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.md,
      children: [for (final badge in badges) _BadgeTile(badge: badge)],
    );
  }
}

class _BadgeTile extends StatelessWidget {
  const _BadgeTile({required this.badge});

  final ProfileBadge badge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final accent = badge.unlocked
        ? theme.colorScheme.primary
        : appColors.textTertiary;

    return SizedBox(
      width: 72.w,
      child: Column(
        children: [
          Container(
            width: 52.w,
            height: 52.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: badge.unlocked
                  ? accent.withValues(alpha: 0.14)
                  : appColors.surfaceMuted,
            ),
            child: Icon(badge.icon, size: 24.sp, color: accent),
          ),
          SizedBox(height: 6.h),
          Text(
            badge.label,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: AppTextStyles.metadata(
              badge.unlocked
                  ? theme.colorScheme.onSurface
                  : appColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
