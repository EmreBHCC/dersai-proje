import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../providers/focus_providers.dart';
import '../widgets/focus_summary_card.dart';
import '../widgets/focus_timer_ring.dart';

class FocusScreen extends ConsumerWidget {
  const FocusScreen({super.key});

  static const List<int> _durations = [15, 25, 45, 60];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timer = ref.watch(focusTimerProvider);
    final summary = ref.watch(focusSummaryProvider);
    final notifier = ref.read(focusTimerProvider.notifier);
    final isIdleLike =
        timer.phase == FocusPhase.idle || timer.phase == FocusPhase.finished;

    return Scaffold(
      appBar: AppBar(title: const Text('Odak Zamanlayıcısı')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(AppSpacing.screenPadding),
          children: [
            SizedBox(height: AppSpacing.md),
            Center(child: FocusTimerRing(state: timer)),
            SizedBox(height: AppSpacing.lg),
            if (isIdleLike) ...[
              _DurationSelector(
                selectedMinutes: timer.totalSeconds ~/ 60,
                durations: _durations,
                onSelected: notifier.selectMinutes,
              ),
              SizedBox(height: AppSpacing.lg),
            ],
            _TimerControls(timer: timer, notifier: notifier),
            SizedBox(height: AppSpacing.xl),
            FocusSummaryCard(summary: summary),
          ],
        ),
      ),
    );
  }
}

class _DurationSelector extends StatelessWidget {
  const _DurationSelector({
    required this.selectedMinutes,
    required this.durations,
    required this.onSelected,
  });

  final int selectedMinutes;
  final List<int> durations;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (final minutes in durations)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: ChoiceChip(
              label: Text('$minutes dk'),
              selected: minutes == selectedMinutes,
              onSelected: (_) => onSelected(minutes),
              labelStyle: AppTextStyles.metadata(
                minutes == selectedMinutes
                    ? Colors.white
                    : appColors.textSecondary,
              ),
              selectedColor: theme.colorScheme.primary,
              backgroundColor: appColors.surfaceMuted,
              showCheckmark: false,
              side: BorderSide.none,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
            ),
          ),
      ],
    );
  }
}

class _TimerControls extends StatelessWidget {
  const _TimerControls({required this.timer, required this.notifier});

  final FocusTimerState timer;
  final FocusTimerNotifier notifier;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isRunning = timer.phase == FocusPhase.running;
    final canReset =
        timer.phase == FocusPhase.paused || timer.phase == FocusPhase.running;

    return Row(
      children: [
        if (canReset) ...[
          Expanded(
            child: SizedBox(
              height: 52.h,
              child: OutlinedButton(
                onPressed: notifier.reset,
                child: const Text('Sıfırla'),
              ),
            ),
          ),
          SizedBox(width: AppSpacing.sm),
        ],
        Expanded(
          flex: 2,
          child: SizedBox(
            height: 52.h,
            child: ElevatedButton(
              onPressed: isRunning ? notifier.pause : notifier.start,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
              ),
              child: Text(
                _label,
                style: AppTextStyles.buttonLabel(Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String get _label {
    return switch (timer.phase) {
      FocusPhase.running => 'Duraklat',
      FocusPhase.paused => 'Devam Et',
      FocusPhase.finished => 'Yeniden Başlat',
      FocusPhase.idle => 'Başlat',
    };
  }
}
