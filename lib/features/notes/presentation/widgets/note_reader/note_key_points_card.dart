import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../app/theme/app_radius.dart';
import '../../../../../app/theme/app_spacing.dart';
import '../../../../../app/theme/app_text_styles.dart';
import '../../../../../app/theme/app_theme_extension.dart';
import '../../../../../core/widgets/markdown_text.dart';
import '../../../domain/note_document.dart';

class NoteKeyPointsCard extends StatelessWidget {
  const NoteKeyPointsCard({super.key, required this.section});

  final NoteSection section;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = context.appColors.success;
    final points = [for (final block in section.blocks) ...block.lines];
    final style = AppTextStyles.body(
      theme.colorScheme.onSurface,
    ).copyWith(height: 1.5);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.star_rounded, size: 22.sp, color: color),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  section.heading,
                  style: AppTextStyles.cardTitle(
                    theme.colorScheme.onSurface,
                  ).copyWith(fontSize: 17.sp),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.sm + 4.h),
          for (final point in points)
            Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 2.h, right: 10.w),
                    child: Icon(
                      Icons.check_circle_rounded,
                      size: 18.sp,
                      color: color,
                    ),
                  ),
                  Expanded(child: InlineMarkdownText(point, style: style)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
