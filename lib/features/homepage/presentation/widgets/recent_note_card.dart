import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_shadows.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../notes/presentation/screens/note_detail_screen.dart';
import '../../domain/models/recent_note.dart';

class RecentNoteCard extends StatelessWidget {
  const RecentNoteCard({super.key, required this.note});

  final RecentNote note;

  void _open(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => NoteDetailScreen(noteId: note.id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final meta = [?note.courseName, note.dayLabel].join(' · ');

    return PressableScale(
      onTap: () => _open(context),
      child: Container(
        width: 176.w,
        padding: EdgeInsets.all(AppSpacing.md - 2.w),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: appColors.border),
          boxShadow: AppShadows.card(theme.brightness),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36.w,
              height: 36.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: note.accentColor.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(note.typeIcon, size: 19.sp, color: note.accentColor),
            ),
            SizedBox(height: AppSpacing.sm + 4.h),
            Text(
              note.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.cardTitle(
                theme.colorScheme.onSurface,
              ).copyWith(height: 1.25),
            ),
            const Spacer(),
            SizedBox(height: AppSpacing.sm),
            Text(
              meta,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.metadata(appColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
