import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_theme_extension.dart';
import '../app_field_label.dart';
import '../pressable_scale.dart';

class ChipOption<T> {
  const ChipOption(this.value, this.label);

  final T value;
  final String label;
}

class SelectableChipGroup<T> extends StatelessWidget {
  const SelectableChipGroup({
    super.key,
    required this.options,
    required this.isSelected,
    required this.onTap,
    this.label,
  });

  final List<ChipOption<T>> options;
  final bool Function(T value) isSelected;
  final ValueChanged<T> onTap;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final title = label;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) AppFieldLabel(title),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final option in options)
              _SelectableChip(
                label: option.label,
                selected: isSelected(option.value),
                onTap: () => onTap(option.value),
              ),
          ],
        ),
      ],
    );
  }
}

class _SelectableChip extends StatelessWidget {
  const _SelectableChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final primary = theme.colorScheme.primary;

    return PressableScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h),
        decoration: BoxDecoration(
          color: selected ? primary : appColors.surfaceMuted,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(color: selected ? primary : appColors.border),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: primary.withValues(alpha: 0.3),
                    blurRadius: 10.r,
                    offset: Offset(0, 3.h),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: AppTextStyles.buttonLabel(
            selected
                ? theme.colorScheme.onPrimary
                : theme.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
