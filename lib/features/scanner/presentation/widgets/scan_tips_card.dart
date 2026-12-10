import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';

class ScanTipsCard extends StatelessWidget {
  const ScanTipsCard({super.key});

  static const List<(IconData, String)> _tips = [
    (Icons.light_mode_rounded, 'Aydınlık bir ortamda, gölge düşürmeden çek.'),
    (
      Icons.crop_free_rounded,
      'Sayfanın tamamı kadraja girsin, yazılar net olsun.',
    ),
    (
      Icons.layers_rounded,
      'Birden fazla sayfayı tek bir notta birleştirebilirsin.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final tipColor = appColors.warning;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.tips_and_updates_rounded,
                size: 20.sp,
                color: tipColor,
              ),
              SizedBox(width: AppSpacing.sm),
              Text(
                'Daha iyi sonuç için',
                style: AppTextStyles.cardTitle(theme.colorScheme.onSurface),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.sm + 4.h),
          for (final tip in _tips)
            Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(tip.$1, size: 18.sp, color: appColors.textTertiary),
                  SizedBox(width: AppSpacing.sm + 2.w),
                  Expanded(
                    child: Text(
                      tip.$2,
                      style: AppTextStyles.body(appColors.textSecondary),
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
