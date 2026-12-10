import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../domain/models/exam.dart';

class ExamDetailInfoCard extends StatelessWidget {
  const ExamDetailInfoCard({super.key, required this.exam});

  final Exam exam;

  List<_InfoEntry> _entries() {
    final duration = exam.durationMinutes;
    return [
      _InfoEntry(
        icon: Icons.menu_book_outlined,
        label: 'Ders',
        value: exam.courseName,
      ),
      if (exam.instructor.isNotEmpty)
        _InfoEntry(
          icon: Icons.person_outline_rounded,
          label: 'Öğretim Üyesi',
          value: exam.instructor,
        ),
      if (duration != null)
        _InfoEntry(
          icon: Icons.timer_outlined,
          label: 'Süre',
          value: '$duration dk',
        ),
      _InfoEntry(
        icon: Icons.location_on_outlined,
        label: 'Salon',
        value: exam.location,
      ),
      if (exam.description.isNotEmpty)
        _InfoEntry(
          icon: Icons.notes_rounded,
          label: 'Açıklama',
          value: exam.description,
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final entries = _entries();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: appColors.border),
      ),
      child: Column(
        children: [
          for (var i = 0; i < entries.length; i++)
            _InfoRow(entry: entries[i], isLast: i == entries.length - 1),
        ],
      ),
    );
  }
}

class _InfoEntry {
  const _InfoEntry({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.entry, required this.isLast});

  final _InfoEntry entry;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Container(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.sm + 2.h),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(bottom: BorderSide(color: appColors.border)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(entry.icon, size: 18.sp, color: appColors.textTertiary),
          SizedBox(width: AppSpacing.sm),
          Text(entry.label, style: AppTextStyles.body(appColors.textSecondary)),
          SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              entry.value,
              textAlign: TextAlign.end,
              style: AppTextStyles.cardTitle(theme.colorScheme.onSurface),
            ),
          ),
        ],
      ),
    );
  }
}
