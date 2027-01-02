import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/shared_preferences_providers.dart';
import '../../l10n/app_localizations.dart';
import 'app_colors.dart';

class AccentOption {
  const AccentOption({
    required this.id,
    required this.labelOf,
    required this.light,
    required this.dark,
  });

  final String id;
  final String Function(AppLocalizations l10n) labelOf;
  final Color light;
  final Color dark;
}

abstract final class AccentOptions {
  static final List<AccentOption> all = [
    AccentOption(
      id: 'blue',
      labelOf: (l10n) => l10n.accentBlue,
      light: AppColors.primary,
      dark: AppColors.primaryDark,
    ),
    AccentOption(
      id: 'purple',
      labelOf: (l10n) => l10n.accentPurple,
      light: Color(0xFF8B5CF6),
      dark: Color(0xFFA996E6),
    ),
    AccentOption(
      id: 'green',
      labelOf: (l10n) => l10n.accentGreen,
      light: Color(0xFF22A06B),
      dark: Color(0xFF5FBF92),
    ),
    AccentOption(
      id: 'orange',
      labelOf: (l10n) => l10n.accentOrange,
      light: Color(0xFFF2780C),
      dark: Color(0xFFE3A06A),
    ),
    AccentOption(
      id: 'pink',
      labelOf: (l10n) => l10n.accentPink,
      light: Color(0xFFE8508A),
      dark: Color(0xFFE08BAA),
    ),
    AccentOption(
      id: 'teal',
      labelOf: (l10n) => l10n.accentTeal,
      light: Color(0xFF1B9AA6),
      dark: Color(0xFF5DB8BF),
    ),
  ];
}

class AccentOptionNotifier extends Notifier<AccentOption> {
  static const String _key = 'accent_color';

  @override
  AccentOption build() {
    final stored = ref.watch(sharedPreferencesProvider).getString(_key);
    return AccentOptions.all.firstWhere(
      (option) => option.id == stored,
      orElse: () => AccentOptions.all.first,
    );
  }

  Future<void> select(AccentOption option) async {
    state = option;
    await ref.read(sharedPreferencesProvider).setString(_key, option.id);
  }
}

final accentOptionProvider =
    NotifierProvider<AccentOptionNotifier, AccentOption>(
      AccentOptionNotifier.new,
    );
