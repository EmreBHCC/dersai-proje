import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';

class ScanStepsRow extends StatelessWidget {
  const ScanStepsRow({super.key});

  static const List<(IconData, String)> _steps = [
    (Icons.photo_camera_rounded, 'Fotoğrafını çek'),
    (Icons.auto_awesome_rounded, 'Yapay zeka okur'),
    (Icons.task_alt_rounded, 'Düzenli not hazır'),
  ];

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < _steps.length; i++) ...[
          if (i > 0)
            Padding(
              padding: EdgeInsets.only(top: 14.h),
              child: Icon(
                Icons.arrow_forward_rounded,
                size: 16.sp,
                color: appColors.textTertiary,
              ),
            ),
          Expanded(
            child: _ScanStep(icon: _steps[i].$1, label: _steps[i].$2),
          ),
        ],
      ],
    );
  }
}

class _ScanStep extends StatelessWidget {
  const _ScanStep({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Column(
      children: [
        Container(
          width: 44.w,
          height: 44.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 22.sp, color: primary),
        ),
        SizedBox(height: AppSpacing.xs + 2.h),
        Text(
          label,
          textAlign: TextAlign.center,
          style: AppTextStyles.metadata(context.appColors.textSecondary),
        ),
      ],
    );
  }
}
