import 'package:flutter/material.dart';

import '../../domain/models/badge_context.dart';

class BadgeDefinition {
  const BadgeDefinition({
    required this.id,
    required this.icon,
    required this.label,
    required this.isUnlocked,
  });

  final String id;
  final IconData icon;
  final String label;
  final bool Function(BadgeContext context) isUnlocked;
}

abstract final class ProfileBadgeDefinitions {
  static final List<BadgeDefinition> all = [
    BadgeDefinition(
      id: 'first-note',
      icon: Icons.edit_note_rounded,
      label: 'İlk Not',
      isUnlocked: (context) => context.totalNotes >= 1,
    ),
    BadgeDefinition(
      id: 'ten-notes',
      icon: Icons.library_books_outlined,
      label: '10 Not',
      isUnlocked: (context) => context.totalNotes >= 10,
    ),
    BadgeDefinition(
      id: 'fifty-notes',
      icon: Icons.auto_stories_outlined,
      label: '50 Not',
      isUnlocked: (context) => context.totalNotes >= 50,
    ),
    BadgeDefinition(
      id: 'first-scan',
      icon: Icons.photo_camera_outlined,
      label: 'İlk Tarama',
      isUnlocked: (context) => context.scannedNotes >= 1,
    ),
    BadgeDefinition(
      id: 'voice-master',
      icon: Icons.mic_none_rounded,
      label: 'Sesli Usta',
      isUnlocked: (context) => context.voiceNotes >= 5,
    ),
    BadgeDefinition(
      id: 'planner',
      icon: Icons.event_available_outlined,
      label: 'Planlı',
      isUnlocked: (context) => context.examCount >= 1,
    ),
    BadgeDefinition(
      id: 'course-collector',
      icon: Icons.menu_book_outlined,
      label: '3 Ders',
      isUnlocked: (context) => context.courseCount >= 3,
    ),
    BadgeDefinition(
      id: 'goal-reached',
      icon: Icons.flag_outlined,
      label: 'Hedef Tamam',
      isUnlocked: (context) =>
          context.weeklyGoal > 0 && context.weekNotes >= context.weeklyGoal,
    ),
    BadgeDefinition(
      id: 'focus-hour',
      icon: Icons.timer_outlined,
      label: 'Odak Ustası',
      isUnlocked: (context) => context.focusMinutes >= 60,
    ),
  ];
}
