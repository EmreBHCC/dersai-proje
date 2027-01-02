import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../app/theme/theme_mode_provider.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/widgets/pressable_scale.dart';

class HomepageHeader extends StatelessWidget {
  const HomepageHeader({
    super.key,
    required this.greeting,
    required this.userFirstName,
    required this.subtitle,
  });

  final String greeting;
  final String userFirstName;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.homeGreetingLine(greeting),
                style: AppTextStyles.greeting(theme.colorScheme.onSurface),
              ),
              Text(
                userFirstName,
                style: AppTextStyles.greeting(theme.colorScheme.primary),
              ),
              if (subtitle.isNotEmpty) ...[
                SizedBox(height: 6.h),
                Text(
                  subtitle,
                  style: AppTextStyles.greetingSubtitle(
                    appColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
        SizedBox(width: AppSpacing.sm),
        const _ThemeToggleButton(),
      ],
    );
  }
}

class _ThemeToggleButton extends ConsumerWidget {
  const _ThemeToggleButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final courseColors = context.appColors.courseColors;
    final color = isDark ? courseColors[2] : courseColors[1];

    return Semantics(
      button: true,
      label: isDark
          ? context.l10n.homeSwitchToLight
          : context.l10n.homeSwitchToDark,
      child: PressableScale(
        onTap: () => ref
            .read(themeModeProvider.notifier)
            .set(isDark ? ThemeMode.light : ThemeMode.dark),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 48.w,
          height: 48.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: color.withValues(alpha: 0.35)),
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 450),
            switchInCurve: Curves.easeOutBack,
            transitionBuilder: (child, animation) => RotationTransition(
              turns: Tween<double>(begin: 0.6, end: 1).animate(animation),
              child: ScaleTransition(scale: animation, child: child),
            ),
            child: Icon(
              isDark ? Icons.wb_sunny_rounded : Icons.nightlight_round,
              key: ValueKey(isDark),
              size: 24.sp,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}
