import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/utils/turkish_date_formatter.dart';
import '../../../../core/widgets/cover_art.dart';
import '../../domain/models/note_item.dart';
import '../../domain/note_document.dart';

class NoteDetailHeader extends StatelessWidget {
  const NoteDetailHeader({
    super.key,
    required this.note,
    required this.document,
    required this.accent,
    this.courseName,
  });

  final NoteItem note;
  final NoteDocument document;
  final Color accent;
  final String? courseName;

  String get _dateLabel {
    final date = note.createdAt;
    return '${date.day} ${TurkishDateFormatter.monthName(date)} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sectionCount = document.sections.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 120.h,
          width: double.infinity,
          child: CoverArt(
            seed: note.id,
            color: accent,
            title: note.title,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            centerChild: Icon(
              note.isVoice
                  ? Icons.graphic_eq_rounded
                  : Icons.auto_stories_rounded,
              size: 44.sp,
              color: theme.colorScheme.onPrimary,
            ),
          ),
        ),
        SizedBox(height: AppSpacing.md),
        Text(
          note.title,
          style: AppTextStyles.greeting(
            theme.colorScheme.onSurface,
          ).copyWith(fontSize: 24.sp, height: 1.25),
        ),
        SizedBox(height: AppSpacing.sm + AppSpacing.xs),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            if (courseName != null)
              _MetaChip(
                icon: Icons.menu_book_rounded,
                label: courseName!,
                color: accent,
                emphasized: true,
              ),
            _MetaChip(
              icon: Icons.calendar_today_rounded,
              label: _dateLabel,
              color: accent,
            ),
            _MetaChip(
              icon: Icons.schedule_rounded,
              label: '${document.readingMinutes} dk okuma',
              color: accent,
            ),
            if (sectionCount > 0)
              _MetaChip(
                icon: Icons.segment_rounded,
                label: '$sectionCount bölüm',
                color: accent,
              ),
          ],
        ),
      ],
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({
    required this.icon,
    required this.label,
    required this.color,
    this.emphasized = false,
  });

  final IconData icon;
  final String label;
  final Color color;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final foreground = emphasized ? color : appColors.textSecondary;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: emphasized
            ? color.withValues(alpha: 0.12)
            : appColors.surfaceMuted,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14.sp, color: foreground),
          SizedBox(width: 5.w),
          Text(label, style: AppTextStyles.metadata(foreground)),
        ],
      ),
    );
  }
}
