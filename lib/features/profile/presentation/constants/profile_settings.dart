import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/models/settings_entry.dart';

abstract final class ProfileSettings {
  static const String darkModeId = 'dark-mode';
  static const String appTourId = 'app-tour';
  static const String privacyPolicyId = 'privacy-policy';
  static const String termsOfUseId = 'terms-of-use';

  static List<SettingsEntry> entries(AppLocalizations l10n) => [
    SettingsEntry(
      id: darkModeId,
      icon: Icons.dark_mode_outlined,
      label: l10n.profileDarkMode,
      kind: SettingsEntryKind.toggle,
      highlighted: false,
    ),
    SettingsEntry(
      id: appTourId,
      icon: Icons.tour_outlined,
      label: l10n.profileAppTour,
      kind: SettingsEntryKind.navigation,
    ),
    SettingsEntry(
      id: privacyPolicyId,
      icon: Icons.privacy_tip_outlined,
      label: l10n.legalPrivacyPolicy,
      kind: SettingsEntryKind.navigation,
      highlighted: false,
    ),
    SettingsEntry(
      id: termsOfUseId,
      icon: Icons.description_outlined,
      label: l10n.legalTermsOfUse,
      kind: SettingsEntryKind.navigation,
      highlighted: false,
    ),
  ];
}
