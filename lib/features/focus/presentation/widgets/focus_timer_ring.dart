import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../providers/focus_providers.dart';

class FocusTimerRing extends StatelessWidget {
  const FocusTimerRing({super.key, required this.state});

  final FocusTimerState state;

  String get _clock {
    final minutes = (state.remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (state.remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  String get _caption {
    return switch (state.phase) {
      FocusPhase.idle => 'Hazır',
      FocusPhase.running => 'Odaklan',
      FocusPhase.paused => 'Duraklatıldı',
      FocusPhase.finished => 'Tamamlandı',
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final size = 240.w;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: state.phase == FocusPhase.finished ? 1 : state.progress,
              strokeWidth: 10.w,
              strokeCap: StrokeCap.round,
              backgroundColor: appColors.surfaceMuted,
              valueColor: AlwaysStoppedAnimation<Color>(
                state.phase == FocusPhase.finished
                    ? appColors.success
                    : theme.colorScheme.primary,
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _clock,
                style: AppTextStyles.greeting(
                  theme.colorScheme.onSurface,
                ).copyWith(fontSize: 52.sp),
              ),
              Text(
                _caption,
                style: AppTextStyles.body(appColors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
