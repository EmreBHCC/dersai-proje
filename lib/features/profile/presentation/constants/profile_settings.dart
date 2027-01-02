import 'package:flutter/material.dart';

import '../../domain/models/settings_entry.dart';

abstract final class ProfileSettings {
  static const String darkModeId = 'dark-mode';
  static const String appTourId = 'app-tour';
  static const String privacyPolicyId = 'privacy-policy';
  static const String termsOfUseId = 'terms-of-use';

  static const List<SettingsEntry> entries = [
    SettingsEntry(
      id: darkModeId,
      icon: Icons.dark_mode_outlined,
      label: 'Karanlık Mod',
      kind: SettingsEntryKind.toggle,
      highlighted: false,
    ),
    SettingsEntry(
      id: appTourId,
      icon: Icons.tour_outlined,
      label: 'Uygulama Turunu Başlat',
      kind: SettingsEntryKind.navigation,
    ),
    SettingsEntry(
      id: privacyPolicyId,
      icon: Icons.privacy_tip_outlined,
      label: 'Gizlilik Politikası',
      kind: SettingsEntryKind.navigation,
      highlighted: false,
    ),
    SettingsEntry(
      id: termsOfUseId,
      icon: Icons.description_outlined,
      label: 'Kullanım Şartları',
      kind: SettingsEntryKind.navigation,
      highlighted: false,
    ),
  ];
}
