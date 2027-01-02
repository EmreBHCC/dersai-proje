import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../providers/profile_goal_providers.dart';

class ProfileGoalCard extends ConsumerWidget {
  const ProfileGoalCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final progress = ref.watch(weeklyGoalProgressProvider).valueOrNull;
    final goal = ref.watch(weeklyGoalProvider);
    final notifier = ref.read(weeklyGoalProvider.notifier);
    final done = progress?.done ?? 0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: appColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.l10n.profileGoalProgress(done, goal),
                  style: AppTextStyles.cardTitle(theme.colorScheme.onSurface),
                ),
              ),
              _StepButton(
                icon: Icons.remove_rounded,
                onTap: () => notifier.change(-1),
              ),
              SizedBox(width: AppSpacing.sm),
              _StepButton(
                icon: Icons.add_rounded,
                onTap: () => notifier.change(1),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              value: progress?.ratio ?? 0,
              minHeight: 8.h,
              backgroundColor: appColors.surfaceMuted,
              valueColor: AlwaysStoppedAnimation<Color>(
                progress?.isReached == true
                    ? appColors.success
                    : theme.colorScheme.primary,
              ),
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            progress?.isReached == true
                ? context.l10n.profileGoalReached
                : context.l10n.profileGoalRemaining(
                    (goal - done).clamp(0, goal),
                  ),
            style: AppTextStyles.metadata(appColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 32.w,
        height: 32.w,
        decoration: BoxDecoration(
          color: appColors.surfaceMuted,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18.sp, color: appColors.textSecondary),
      ),
    );
  }
}
