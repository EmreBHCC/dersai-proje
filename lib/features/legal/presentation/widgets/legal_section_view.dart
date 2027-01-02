import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../domain/models/legal_document.dart';

class LegalSectionView extends StatelessWidget {
  const LegalSectionView({super.key, required this.section});

  final LegalSection section;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bodyStyle = AppTextStyles.body(
      context.appColors.textSecondary,
    ).copyWith(height: 1.55);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          section.heading,
          style: AppTextStyles.cardTitle(theme.colorScheme.onSurface),
        ),
        SizedBox(height: AppSpacing.sm),
        for (final paragraph in section.paragraphs)
          Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(paragraph, style: bodyStyle),
          ),
        for (final bullet in section.bullets)
          _LegalBullet(text: bullet, style: bodyStyle),
      ],
    );
  }
}

class _LegalBullet extends StatelessWidget {
  const _LegalBullet({required this.text, required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.xs + 2.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 9.h, right: AppSpacing.sm + 2.w),
            child: Container(
              width: 5.w,
              height: 5.w,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
  }
}
