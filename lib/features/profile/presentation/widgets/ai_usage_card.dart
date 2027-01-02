import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/network/ai_usage_guard.dart';
import '../../../../core/providers/ai_usage_providers.dart';

class AiUsageCard extends ConsumerWidget {
  const AiUsageCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final usage = ref.watch(aiUsageProvider);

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
          _UsageRow(
            icon: Icons.auto_awesome_rounded,
            label: context.l10n.profileAiRequests,
            used: usage.countOf(AiUsageKind.request),
            limit: AiUsageNotifier.limitOf(AiUsageKind.request),
          ),
          SizedBox(height: AppSpacing.md),
          _UsageRow(
            icon: Icons.document_scanner_rounded,
            label: context.l10n.profileScannedPages,
            used: usage.countOf(AiUsageKind.image),
            limit: AiUsageNotifier.limitOf(AiUsageKind.image),
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            context.l10n.profileAiResetNote,
            style: AppTextStyles.metadata(appColors.textTertiary),
          ),
        ],
      ),
    );
  }
}

class _UsageRow extends StatelessWidget {
  const _UsageRow({
    required this.icon,
    required this.label,
    required this.used,
    required this.limit,
  });

  final IconData icon;
  final String label;
  final int used;
  final int limit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final ratio = (used / limit).clamp(0.0, 1.0);
    final exhausted = used >= limit;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18.sp, color: theme.colorScheme.primary),
            SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.body(theme.colorScheme.onSurface),
              ),
            ),
            Text(
              '$used / $limit',
              style: AppTextStyles.cardTitle(
                exhausted
                    ? theme.colorScheme.error
                    : theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.sm),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 6.h,
            backgroundColor: appColors.surfaceMuted,
            valueColor: AlwaysStoppedAnimation<Color>(
              exhausted ? theme.colorScheme.error : theme.colorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }
}
