import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/utils/turkish_date_formatter.dart';
import '../../../../core/widgets/cover_art.dart';
import '../../domain/models/note_item.dart';

class NoteListTile extends StatelessWidget {
  const NoteListTile({
    super.key,
    required this.note,
    required this.color,
    required this.pinned,
    required this.onTap,
    this.courseName,
  });

  final NoteItem note;
  final Color color;
  final bool pinned;
  final String? courseName;
  final VoidCallback onTap;

  String get _subtitle {
    final day = TurkishDateFormatter.relativeDay(
      note.createdAt,
      DateTime.now(),
    );
    return courseName == null ? day : '$courseName · $day';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: Container(
        padding: EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: appColors.border),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 60.w,
              height: 60.w,
              child: CoverArt(
                seed: note.id,
                color: color,
                title: note.title,
                labelSize: 18,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    note.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.cardTitle(theme.colorScheme.onSurface),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    _subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.metadata(appColors.textSecondary),
                  ),
                ],
              ),
            ),
            if (pinned)
              Icon(
                Icons.push_pin,
                size: 18.sp,
                color: theme.colorScheme.primary,
              ),
          ],
        ),
      ),
    );
  }
}
