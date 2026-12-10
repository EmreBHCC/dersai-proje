import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../app/theme/app_radius.dart';
import '../../../../../app/theme/app_spacing.dart';
import '../../../../../app/theme/app_text_styles.dart';
import '../../../../../app/theme/app_theme_extension.dart';
import '../../../domain/note_document.dart';
import 'note_block_list.dart';

class NoteSummaryCard extends StatelessWidget {
  const NoteSummaryCard({
    super.key,
    required this.blocks,
    required this.accent,
    required this.highlighted,
  });

  final List<NoteBlock> blocks;
  final Color accent;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: highlighted
            ? accent.withValues(alpha: 0.08)
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: highlighted ? accent.withValues(alpha: 0.3) : appColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                highlighted ? Icons.auto_awesome_rounded : Icons.notes_rounded,
                size: 18.sp,
                color: accent,
              ),
              SizedBox(width: 6.w),
              Text(
                highlighted ? 'Özet' : 'Not',
                style: AppTextStyles.buttonLabel(accent),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.sm),
          NoteBlockList(blocks: blocks, accent: accent),
        ],
      ),
    );
  }
}
