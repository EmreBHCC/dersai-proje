import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../courses/presentation/screens/weekly_program_screen.dart';
import '../../../flashcards/presentation/screens/flashcard_decks_screen.dart';
import '../../../focus/presentation/screens/focus_screen.dart';
import '../screens/how_it_works_screen.dart';

class HomeTool {
  const HomeTool({
    required this.labelOf,
    required this.icon,
    required this.colorIndex,
    required this.builder,
  });

  final String Function(AppLocalizations l10n) labelOf;
  final IconData icon;
  final int colorIndex;
  final WidgetBuilder builder;
}

abstract final class HomeTools {
  static final List<HomeTool> all = [
    HomeTool(
      labelOf: (l10n) => l10n.homeToolFlashcards,
      icon: Icons.style_rounded,
      colorIndex: 1,
      builder: (_) => const FlashcardDecksScreen(),
    ),
    HomeTool(
      labelOf: (l10n) => l10n.homeToolFocus,
      icon: Icons.timer_rounded,
      colorIndex: 3,
      builder: (_) => const FocusScreen(),
    ),
    HomeTool(
      labelOf: (l10n) => l10n.homeToolProgram,
      icon: Icons.calendar_view_week_rounded,
      colorIndex: 5,
      builder: (_) => const WeeklyProgramScreen(),
    ),
    HomeTool(
      labelOf: (l10n) => l10n.homeToolGuide,
      icon: Icons.lightbulb_rounded,
      colorIndex: 2,
      builder: (_) => const HowItWorksScreen(),
    ),
  ];
}
