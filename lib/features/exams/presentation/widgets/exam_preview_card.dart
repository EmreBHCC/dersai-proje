import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/utils/turkish_date_formatter.dart';
import '../../../../core/widgets/cover_art.dart';

class ExamPreviewCard extends StatelessWidget {
  const ExamPreviewCard({
    super.key,
    required this.title,
    required this.color,
    this.courseName,
    this.dateTime,
  });

  final String title;
  final Color color;
  final String? courseName;
  final DateTime? dateTime;

  static (String, String) _countdown(DateTime target, DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(target.year, target.month, target.day);
    final days = day.difference(today).inDays;
    if (days < 0) return ('Geçti', '');
    if (days == 0) return ('Bugün', '');
    if (days == 1) return ('Yarın', '');
    return ('$days', 'gün kaldı');
  }

  @override
  Widget build(BuildContext context) {
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    final when = dateTime;
    final course = courseName;
    final countdown = when == null ? null : _countdown(when, DateTime.now());
    final dateLabel = when == null
        ? 'Tarih ve saat seç'
        : '${TurkishDateFormatter.fullDate(when)} · '
              '${when.hour.toString().padLeft(2, '0')}:${when.minute.toString().padLeft(2, '0')}';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 150.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.32),
            blurRadius: 20.r,
            offset: Offset(0, 8.h),
          ),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CoverArt(
            seed: 'exam-preview',
            color: color,
            title: title,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            showBadge: false,
          ),
          Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (course != null)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 3.h,
                          ),
                          decoration: BoxDecoration(
                            color: onPrimary.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                          ),
                          child: Text(
                            course,
                            style: AppTextStyles.metadata(onPrimary),
                          ),
                        ),
                      SizedBox(height: AppSpacing.sm),
                      Text(
                        title.isEmpty ? 'Sınav adı' : title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.sectionTitle(onPrimary),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        dateLabel,
                        maxLines: 2,
                        style: AppTextStyles.metadata(
                          onPrimary.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                if (countdown != null) ...[
                  SizedBox(width: AppSpacing.sm),
                  _CountdownBadge(value: countdown.$1, caption: countdown.$2),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CountdownBadge extends StatelessWidget {
  const _CountdownBadge({required this.value, required this.caption});

  final String value;
  final String caption;

  @override
  Widget build(BuildContext context) {
    final onPrimary = Theme.of(context).colorScheme.onPrimary;

    return Container(
      width: 78.w,
      height: 78.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: onPrimary.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: onPrimary.withValues(alpha: 0.45)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            child: Text(
              value,
              style: AppTextStyles.statValue(
                onPrimary,
              ).copyWith(fontSize: caption.isEmpty ? 18.sp : 26.sp),
            ),
          ),
          if (caption.isNotEmpty)
            Text(
              caption,
              style: AppTextStyles.metadata(
                onPrimary,
              ).copyWith(fontSize: 11.sp),
            ),
        ],
      ),
    );
  }
}
