import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../app/theme/app_radius.dart';
import '../../../../../app/theme/app_spacing.dart';
import '../../../../../app/theme/app_text_styles.dart';
import '../../../../../app/theme/app_theme_extension.dart';

enum VoiceRecordingState { unavailable, idle, listening, paused }

class VoiceStatusLabel extends StatelessWidget {
  const VoiceStatusLabel({
    super.key,
    required this.state,
    required this.elapsed,
  });

  final VoiceRecordingState state;
  final ValueListenable<Duration> elapsed;

  static String _format(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final listening = state == VoiceRecordingState.listening;
    final badgeColor = listening
        ? theme.colorScheme.error
        : appColors.textTertiary;
    final (label, hint) = switch (state) {
      VoiceRecordingState.unavailable => (
        'Mikrofon kullanılamıyor',
        'Uygulamaya mikrofon izni verdiğinden emin ol.',
      ),
      VoiceRecordingState.idle => (
        'Hazır',
        'Başlamak için mikrofona dokun ve konuşmaya başla.',
      ),
      VoiceRecordingState.listening => (
        'Dinleniyor',
        'Durdurmak için tekrar dokun.',
      ),
      VoiceRecordingState.paused => (
        'Duraklatıldı',
        'Devam etmek için dokun, söylediklerin metnin sonuna eklenir.',
      ),
    };

    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: badgeColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 8.w,
                height: 8.w,
                decoration: BoxDecoration(
                  color: badgeColor,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 6.w),
              Text(label, style: AppTextStyles.buttonLabel(badgeColor)),
            ],
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        ValueListenableBuilder<Duration>(
          valueListenable: elapsed,
          builder: (context, value, _) => Text(
            _format(value),
            style: AppTextStyles.greeting(
              theme.colorScheme.onSurface,
            ).copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
          ),
        ),
        SizedBox(height: AppSpacing.xs),
        Text(
          hint,
          textAlign: TextAlign.center,
          style: AppTextStyles.body(appColors.textSecondary),
        ),
      ],
    );
  }
}
