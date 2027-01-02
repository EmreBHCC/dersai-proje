import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/app_locale_provider.dart';
import '../../../../core/services/supabase_service.dart';
import '../../../../core/utils/initials.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../courses/presentation/providers/add_course_providers.dart';
import '../../../homepage/presentation/providers/homepage_providers.dart';
import '../../../notes/presentation/providers/note_providers.dart';
import '../../domain/models/profile_activity.dart';
import '../../domain/models/profile_stat.dart';
import '../../domain/models/streak_day.dart';
import '../../domain/models/subject_distribution.dart';
import '../../domain/models/user_profile.dart';
import '../mappers/profile_activity_mapper.dart';
import 'profile_goal_providers.dart';

List<String> _streakDayLabels(AppLocalizations l10n) => [
  l10n.profileWeekdayMon,
  l10n.profileWeekdayTue,
  l10n.profileWeekdayWed,
  l10n.profileWeekdayThu,
  l10n.profileWeekdayFri,
  l10n.profileWeekdaySat,
  l10n.profileWeekdaySun,
];

List<ProfileStat> _profileStats(
  AppLocalizations l10n, {
  required String total,
  required String scanned,
  required String voice,
  required String courses,
}) => [
  ProfileStat(value: total, label: l10n.profileStatTotalNotes),
  ProfileStat(value: scanned, label: l10n.profileStatScannedNotes),
  ProfileStat(value: voice, label: l10n.profileStatVoiceNotes),
  ProfileStat(value: courses, label: l10n.profileStatCourses),
];

final userProfileProvider = FutureProvider.autoDispose<UserProfile>((
  ref,
) async {
  final fullName = ref.watch(userFullNameProvider);
  final email = SupabaseService.client.auth.currentUser?.email ?? '';
  final courses = await ref.watch(myCoursesProvider.future);
  final types = await ref.watch(noteTypesProvider.future);
  final l10n = ref.read(appLocalizationsProvider);

  int countOfType(String type) => types.where((value) => value == type).length;

  return UserProfile(
    fullName: fullName,
    initials: initialsOf(fullName),
    email: email,
    stats: _profileStats(
      l10n,
      total: '${types.length}',
      scanned: '${countOfType('scanned_page')}',
      voice: '${countOfType('voice_note')}',
      courses: '${courses.length}',
    ),
  );
});

UserProfile buildProfilePlaceholder(String fullName, AppLocalizations l10n) {
  return UserProfile(
    fullName: fullName,
    initials: initialsOf(fullName),
    email: '',
    stats: _profileStats(
      l10n,
      total: '–',
      scanned: '–',
      voice: '–',
      courses: '–',
    ),
  );
}

final weeklyStreakProvider = FutureProvider.autoDispose<WeeklyStreak>((
  ref,
) async {
  final dates = await ref.watch(weeklyNoteDatesProvider.future);

  return buildWeeklyStreak({
    for (final date in dates) _dateKey(date),
  }, ref.read(appLocalizationsProvider));
});

WeeklyStreak buildWeeklyStreak(Set<String> activeDates, AppLocalizations l10n) {
  final labels = _streakDayLabels(l10n);
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final monday = _startOfWeek(now);

  var activeCount = 0;
  final days = List.generate(7, (index) {
    final date = monday.add(Duration(days: index));
    final completed = activeDates.contains(_dateKey(date));
    if (completed) activeCount++;
    return StreakDay(
      label: labels[index],
      dayNumber: date.day,
      completed: completed,
      isToday: date == today,
    );
  });

  return WeeklyStreak(
    title: l10n.profileStreakActiveDays(activeCount),
    statusLabel: activeCount > 0
        ? l10n.profileStreakThisWeek
        : l10n.profileStreakNotStarted,
    days: days,
  );
}

DateTime _startOfWeek(DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  return today.subtract(Duration(days: today.weekday - 1));
}

String _dateKey(DateTime date) => date.toIso8601String().split('T').first;

final subjectDistributionProvider =
    FutureProvider.autoDispose<List<SubjectDistribution>>((ref) async {
      final courses = await ref.watch(myCoursesProvider.future);
      final counts = await ref.watch(noteCountsByCourseProvider.future);
      final maxCount = counts.values.fold<int>(1, (a, b) => a > b ? a : b);

      return courses.map((course) {
        final count = counts[course.id] ?? 0;
        return SubjectDistribution(
          name: course.dersAdi,
          noteCount: count,
          ratio: count == 0 ? 0 : count / maxCount,
        );
      }).toList();
    });

final recentActivityProvider =
    Provider.autoDispose<AsyncValue<List<ProfileActivity>>>((ref) {
      return ref
          .watch(recentNoteRowsProvider)
          .whenData(
            (rows) => toProfileActivities(
              rows,
              ref.watch(appLocalizationsProvider),
              ref.watch(appDateFormatterProvider),
              DateTime.now(),
            ),
          );
    });
