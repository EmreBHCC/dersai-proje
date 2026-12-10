import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/widgets/pressable_scale.dart';

class ScanSourceOptionCard extends StatelessWidget {
  const ScanSourceOptionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.primary = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final accent = theme.colorScheme.primary;
    final onAccent = theme.colorScheme.onPrimary;
    final titleColor = primary ? onAccent : theme.colorScheme.onSurface;
    final subtitleColor = primary
        ? onAccent.withValues(alpha: 0.85)
        : appColors.textSecondary;

    return PressableScale(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          color: primary ? null : theme.colorScheme.surface,
          border: primary ? null : Border.all(color: appColors.border),
          gradient: primary
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.lerp(accent, theme.colorScheme.surface, 0.15)!,
                    accent,
                  ],
                )
              : null,
          boxShadow: primary
              ? [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.3),
                    blurRadius: 18.r,
                    offset: Offset(0, 8.h),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Container(
              width: 52.w,
              height: 52.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: primary
                    ? onAccent.withValues(alpha: 0.2)
                    : accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(
                icon,
                size: 26.sp,
                color: primary ? onAccent : accent,
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.cardTitle(titleColor)),
                  SizedBox(height: 3.h),
                  Text(subtitle, style: AppTextStyles.metadata(subtitleColor)),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16.sp,
              color: primary ? onAccent : appColors.textTertiary,
            ),
          ],
        ),
      ),
    );
  }
}
