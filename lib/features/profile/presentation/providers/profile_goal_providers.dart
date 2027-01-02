import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/app_locale_provider.dart';
import '../../../../core/providers/shared_preferences_providers.dart';
import '../../../courses/presentation/providers/add_course_providers.dart';
import '../../../exams/presentation/providers/add_exam_providers.dart';
import '../../../focus/presentation/providers/focus_providers.dart';
import '../../../notes/presentation/providers/note_providers.dart';
import '../../domain/models/badge_context.dart';
import '../../domain/models/profile_badge.dart';
import '../../domain/models/weekly_goal_progress.dart';
import '../constants/profile_badge_definitions.dart';

final noteTypesProvider = FutureProvider.autoDispose<List<String>>((ref) {
  return ref.watch(noteRepositoryProvider).fetchNoteTypes();
});

final weeklyNoteDatesProvider = FutureProvider.autoDispose<List<DateTime>>((
  ref,
) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final monday = today.subtract(Duration(days: today.weekday - 1));
  return ref.watch(noteRepositoryProvider).fetchNoteDatesSince(monday);
});

class WeeklyGoalNotifier extends Notifier<int> {
  static const String _key = 'weekly_note_goal';
  static const int defaultGoal = 5;
  static const int minGoal = 1;
  static const int maxGoal = 30;

  @override
  int build() {
    return ref.watch(sharedPreferencesProvider).getInt(_key) ?? defaultGoal;
  }

  Future<void> change(int delta) async {
    final next = (state + delta).clamp(minGoal, maxGoal);
    state = next;
    await ref.read(sharedPreferencesProvider).setInt(_key, next);
  }
}

final weeklyGoalProvider = NotifierProvider<WeeklyGoalNotifier, int>(
  WeeklyGoalNotifier.new,
);

final weeklyGoalProgressProvider =
    Provider.autoDispose<AsyncValue<WeeklyGoalProgress>>((ref) {
      final goal = ref.watch(weeklyGoalProvider);
      return ref
          .watch(weeklyNoteDatesProvider)
          .whenData(
            (dates) => WeeklyGoalProgress(goal: goal, done: dates.length),
          );
    });

final profileBadgesProvider = Provider.autoDispose<List<ProfileBadge>>((ref) {
  final types = ref.watch(noteTypesProvider).valueOrNull ?? const [];
  final context = BadgeContext(
    totalNotes: types.length,
    scannedNotes: types.where((type) => type == 'scanned_page').length,
    voiceNotes: types.where((type) => type == 'voice_note').length,
    courseCount: ref.watch(myCoursesProvider).valueOrNull?.length ?? 0,
    examCount: ref.watch(myExamsProvider).valueOrNull?.length ?? 0,
    weekNotes: ref.watch(weeklyNoteDatesProvider).valueOrNull?.length ?? 0,
    weeklyGoal: ref.watch(weeklyGoalProvider),
    focusMinutes: ref.watch(focusSummaryProvider).totalMinutes,
  );

  final l10n = ref.watch(appLocalizationsProvider);

  return [
    for (final definition in ProfileBadgeDefinitions.all)
      ProfileBadge(
        id: definition.id,
        icon: definition.icon,
        label: definition.labelOf(l10n),
        unlocked: definition.isUnlocked(context),
      ),
  ];
});
