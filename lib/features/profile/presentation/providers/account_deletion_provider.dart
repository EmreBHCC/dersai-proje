import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/accent_color_provider.dart';
import '../../../../app/theme/theme_mode_provider.dart';
import '../../../../core/providers/ai_usage_providers.dart';
import '../../../../core/providers/notification_providers.dart';
import '../../../../core/providers/shared_preferences_providers.dart';
import '../../../app_tour/presentation/providers/app_tour_providers.dart';
import '../../../auth/presentation/providers/user_session_provider.dart';
import '../../../exams/presentation/providers/study_progress_providers.dart';
import '../../../flashcards/presentation/providers/flashcard_providers.dart';
import '../../../focus/presentation/providers/focus_providers.dart';
import '../../../notes/presentation/providers/note_library_providers.dart';
import 'profile_goal_providers.dart';

final accountDeletionProvider = Provider<AccountDeletion>(AccountDeletion.new);

class AccountDeletion {
  const AccountDeletion(this._ref);

  final Ref _ref;

  Future<void> deleteAccount() async {
    await _ref.read(userSessionProvider.notifier).deleteAccount();
    await _ref.read(notificationServiceProvider).cancelAll();
    await _ref.read(sharedPreferencesProvider).clear();
    _resetLocalState();
  }

  void _resetLocalState() {
    _ref
      ..invalidate(flashcardDecksProvider)
      ..invalidate(focusStatsProvider)
      ..invalidate(aiUsageProvider)
      ..invalidate(studyProgressProvider)
      ..invalidate(weeklyGoalProvider)
      ..invalidate(notePinsProvider)
      ..invalidate(themeModeProvider)
      ..invalidate(accentOptionProvider)
      ..invalidate(appTourCompletedProvider);
  }
}
