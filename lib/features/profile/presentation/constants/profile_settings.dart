import 'package:flutter/material.dart';

import '../../domain/models/settings_entry.dart';

abstract final class ProfileSettings {
  static const String darkModeId = 'dark-mode';
  static const String appTourId = 'app-tour';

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
  ];
}
