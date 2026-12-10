import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_theme_extension.dart';
import '../pressable_scale.dart';

class PickerTile extends StatelessWidget {
  const PickerTile({
    super.key,
    required this.icon,
    required this.label,
    required this.placeholder,
    required this.onTap,
    this.value,
  });

  final IconData icon;
  final String label;
  final String placeholder;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final primary = theme.colorScheme.primary;
    final current = value;
    final filled = current != null;

    return PressableScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(AppSpacing.sm + 4.w),
        decoration: BoxDecoration(
          color: filled
              ? primary.withValues(alpha: 0.08)
              : appColors.surfaceMuted,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: filled ? primary.withValues(alpha: 0.5) : appColors.border,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 22.sp,
              color: filled ? primary : appColors.textTertiary,
            ),
            SizedBox(width: AppSpacing.sm + 2.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTextStyles.metadata(appColors.textSecondary),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    current ?? placeholder,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.cardTitle(
                      filled
                          ? theme.colorScheme.onSurface
                          : appColors.textTertiary,
                    ),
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
