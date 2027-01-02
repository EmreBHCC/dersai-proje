import 'package:flutter/material.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../domain/models/focus_summary.dart';

class FocusSummaryCard extends StatelessWidget {
  const FocusSummaryCard({super.key, required this.summary});

  final FocusSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.md,
        horizontal: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: appColors.border),
      ),
      child: Row(
        children: [
          _SummaryItem(
            label: context.l10n.focusSummaryToday,
            minutes: summary.todayMinutes,
          ),
          _SummaryItem(
            label: context.l10n.focusSummaryWeek,
            minutes: summary.weekMinutes,
          ),
          _SummaryItem(
            label: context.l10n.focusSummaryTotal,
            minutes: summary.totalMinutes,
          ),
        ],
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({required this.label, required this.minutes});

  final String label;
  final int minutes;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Expanded(
      child: Column(
        children: [
          Text(
            context.l10n.commonMinutes(minutes),
            style: AppTextStyles.statValue(theme.colorScheme.onSurface),
          ),
          Text(label, style: AppTextStyles.metadata(appColors.textSecondary)),
        ],
      ),
    );
  }
}
