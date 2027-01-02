import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../app/theme/theme_mode_provider.dart';
import '../../../app_tour/presentation/providers/app_tour_providers.dart';
import '../../../legal/data/legal_documents.dart';
import '../../../legal/presentation/screens/legal_document_screen.dart';
import '../../domain/models/settings_entry.dart';
import '../constants/profile_settings.dart';

class ProfileSettingsCard extends ConsumerStatefulWidget {
  const ProfileSettingsCard({super.key, required this.entries});

  final List<SettingsEntry> entries;

  @override
  ConsumerState<ProfileSettingsCard> createState() =>
      _ProfileSettingsCardState();
}

class _ProfileSettingsCardState extends ConsumerState<ProfileSettingsCard> {
  static const String _darkModeId = ProfileSettings.darkModeId;

  late final Map<String, bool> _toggles = {
    for (final entry in widget.entries)
      if (entry.kind == SettingsEntryKind.toggle) entry.id: entry.initialValue,
  };

  bool _valueFor(SettingsEntry entry, ThemeMode themeMode) {
    if (entry.id == _darkModeId) return themeMode == ThemeMode.dark;
    return _toggles[entry.id] ?? false;
  }

  void _onToggle(SettingsEntry entry, bool value) {
    if (entry.id == _darkModeId) {
      ref
          .read(themeModeProvider.notifier)
          .set(value ? ThemeMode.dark : ThemeMode.light);
      return;
    }
    setState(() => _toggles[entry.id] = value);
  }

  void _onNavigate(SettingsEntry entry) {
    switch (entry.id) {
      case ProfileSettings.appTourId:
        ref.read(appTourReplayRequestProvider.notifier).request();
      case ProfileSettings.privacyPolicyId:
        LegalDocumentScreen.open(context, LegalDocuments.privacyPolicy);
      case ProfileSettings.termsOfUseId:
        LegalDocumentScreen.open(context, LegalDocuments.termsOfUse);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final themeMode = ref.watch(themeModeProvider);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: appColors.border),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Column(
          children: [
            for (var i = 0; i < widget.entries.length; i++) ...[
              if (i > 0)
                Divider(height: 1, thickness: 1, color: appColors.surfaceMuted),
              _SettingsRow(
                entry: widget.entries[i],
                value: _valueFor(widget.entries[i], themeMode),
                onToggle: (v) => _onToggle(widget.entries[i], v),
                onNavigate: () => _onNavigate(widget.entries[i]),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.entry,
    required this.value,
    required this.onToggle,
    required this.onNavigate,
  });

  final SettingsEntry entry;
  final bool value;
  final ValueChanged<bool> onToggle;
  final VoidCallback onNavigate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    final accent = entry.highlighted
        ? theme.colorScheme.primary
        : appColors.textSecondary;
    final background = entry.highlighted
        ? theme.colorScheme.primary.withValues(alpha: 0.12)
        : appColors.surfaceMuted;

    final isToggle = entry.kind == SettingsEntryKind.toggle;

    return InkWell(
      onTap: isToggle ? () => onToggle(!value) : onNavigate,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.sm + 6.w,
          vertical: AppSpacing.sm + 5.h,
        ),
        child: Row(
          children: [
            Container(
              width: 28.w,
              height: 28.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(AppRadius.sm - 2.r),
              ),
              child: Icon(entry.icon, size: 14.sp, color: accent),
            ),
            SizedBox(width: AppSpacing.sm + 2.w),
            Expanded(
              child: Text(
                entry.label,
                style: AppTextStyles.metadata(
                  theme.colorScheme.onSurface,
                ).copyWith(fontSize: 15.sp, fontWeight: FontWeight.w500),
              ),
            ),
            if (isToggle)
              _MiniSwitch(value: value, onChanged: onToggle)
            else
              Icon(
                Icons.chevron_right_rounded,
                size: 16.sp,
                color: appColors.textTertiary,
              ),
          ],
        ),
      ),
    );
  }
}

class _MiniSwitch extends StatelessWidget {
  const _MiniSwitch({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
        width: 38.w,
        height: 22.h,
        padding: EdgeInsets.all(2.w),
        decoration: BoxDecoration(
          color: value ? theme.colorScheme.primary : appColors.border,
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 18.w,
            height: 18.w,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
