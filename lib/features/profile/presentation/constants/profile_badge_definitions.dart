import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/models/badge_context.dart';

class BadgeDefinition {
  const BadgeDefinition({
    required this.id,
    required this.icon,
    required this.labelOf,
    required this.isUnlocked,
  });

  final String id;
  final IconData icon;
  final String Function(AppLocalizations l10n) labelOf;
  final bool Function(BadgeContext context) isUnlocked;
}

abstract final class ProfileBadgeDefinitions {
  static final List<BadgeDefinition> all = [
    BadgeDefinition(
      id: 'first-note',
      icon: Icons.edit_note_rounded,
      labelOf: (l10n) => l10n.badgeFirstNote,
      isUnlocked: (context) => context.totalNotes >= 1,
    ),
    BadgeDefinition(
      id: 'ten-notes',
      icon: Icons.library_books_outlined,
      labelOf: (l10n) => l10n.badgeTenNotes,
      isUnlocked: (context) => context.totalNotes >= 10,
    ),
    BadgeDefinition(
      id: 'fifty-notes',
      icon: Icons.auto_stories_outlined,
      labelOf: (l10n) => l10n.badgeFiftyNotes,
      isUnlocked: (context) => context.totalNotes >= 50,
    ),
    BadgeDefinition(
      id: 'first-scan',
      icon: Icons.photo_camera_outlined,
      labelOf: (l10n) => l10n.badgeFirstScan,
      isUnlocked: (context) => context.scannedNotes >= 1,
    ),
    BadgeDefinition(
      id: 'voice-master',
      icon: Icons.mic_none_rounded,
      labelOf: (l10n) => l10n.badgeVoiceMaster,
      isUnlocked: (context) => context.voiceNotes >= 5,
    ),
    BadgeDefinition(
      id: 'planner',
      icon: Icons.event_available_outlined,
      labelOf: (l10n) => l10n.badgePlanner,
      isUnlocked: (context) => context.examCount >= 1,
    ),
    BadgeDefinition(
      id: 'course-collector',
      icon: Icons.menu_book_outlined,
      labelOf: (l10n) => l10n.badgeCourseCollector,
      isUnlocked: (context) => context.courseCount >= 3,
    ),
    BadgeDefinition(
      id: 'goal-reached',
      icon: Icons.flag_outlined,
      labelOf: (l10n) => l10n.badgeGoalReached,
      isUnlocked: (context) =>
          context.weeklyGoal > 0 && context.weekNotes >= context.weeklyGoal,
    ),
    BadgeDefinition(
      id: 'focus-hour',
      icon: Icons.timer_outlined,
      labelOf: (l10n) => l10n.badgeFocusHour,
      isUnlocked: (context) => context.focusMinutes >= 60,
    ),
  ];
}
