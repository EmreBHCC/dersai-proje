import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../app/theme/app_radius.dart';
import '../../../../../app/theme/app_theme_extension.dart';

class VoiceLevelBars extends StatelessWidget {
  const VoiceLevelBars({
    super.key,
    required this.levels,
    required this.active,
    this.barCount = 28,
  });

  final ValueListenable<List<double>> levels;
  final bool active;
  final int barCount;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final activeColor = scheme.error;
    final idleColor = context.appColors.border;
    final maxHeight = 44.h;
    final minHeight = 4.h;

    return SizedBox(
      height: maxHeight,
      child: ValueListenableBuilder<List<double>>(
        valueListenable: levels,
        builder: (context, values, _) {
          final recent = values.length > barCount
              ? values.sublist(values.length - barCount)
              : values;
          final padded = [
            ...List<double>.filled(barCount - recent.length, 0),
            ...recent,
          ];

          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              for (final level in padded)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 120),
                  curve: Curves.easeOut,
                  margin: EdgeInsets.symmetric(horizontal: 1.5.w),
                  width: 4.w,
                  height: active
                      ? minHeight + (maxHeight - minHeight) * level
                      : minHeight,
                  decoration: BoxDecoration(
                    color: active
                        ? activeColor.withValues(alpha: 0.35 + 0.65 * level)
                        : idleColor,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
