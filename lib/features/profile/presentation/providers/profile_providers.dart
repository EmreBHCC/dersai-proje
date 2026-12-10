import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/supabase_service.dart';
import '../../../../core/utils/initials.dart';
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

const List<String> _streakDayLabels = [
  'Pt',
  'Sa',
  'Ça',
  'Pe',
  'Cu',
  'Ct',
  'Pz',
];

final userProfileProvider = FutureProvider.autoDispose<UserProfile>((
  ref,
) async {
  final fullName = ref.watch(userFullNameProvider);
  final email = SupabaseService.client.auth.currentUser?.email ?? '';
  final courses = await ref.watch(myCoursesProvider.future);
  final types = await ref.watch(noteTypesProvider.future);

  int countOfType(String type) => types.where((value) => value == type).length;

  return UserProfile(
    fullName: fullName,
    initials: initialsOf(fullName),
    email: email,
    stats: [
      ProfileStat(value: '${types.length}', label: 'Toplam\nNot'),
      ProfileStat(
        value: '${countOfType('scanned_page')}',
        label: 'Taranan\nNot',
      ),
      ProfileStat(value: '${countOfType('voice_note')}', label: 'Sesli\nNot'),
      ProfileStat(value: '${courses.length}', label: 'Ders'),
    ],
  );
});

UserProfile buildProfilePlaceholder(String fullName) {
  return UserProfile(
    fullName: fullName,
    initials: initialsOf(fullName),
    email: '',
    stats: const [
      ProfileStat(value: '–', label: 'Toplam\nNot'),
      ProfileStat(value: '–', label: 'Taranan\nNot'),
      ProfileStat(value: '–', label: 'Sesli\nNot'),
      ProfileStat(value: '–', label: 'Ders'),
    ],
  );
}

final weeklyStreakProvider = FutureProvider.autoDispose<WeeklyStreak>((
  ref,
) async {
  final dates = await ref.watch(weeklyNoteDatesProvider.future);

  return buildWeeklyStreak({for (final date in dates) _dateKey(date)});
});

WeeklyStreak buildWeeklyStreak(Set<String> activeDates) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final monday = _startOfWeek(now);

  var activeCount = 0;
  final days = List.generate(7, (index) {
    final date = monday.add(Duration(days: index));
    final completed = activeDates.contains(_dateKey(date));
    if (completed) activeCount++;
    return StreakDay(
      label: _streakDayLabels[index],
      dayNumber: date.day,
      completed: completed,
      isToday: date == today,
    );
  });

  return WeeklyStreak(
    title: '$activeCount gün aktif',
    statusLabel: activeCount > 0 ? 'bu hafta' : 'henüz başlamadı',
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
          .whenData((rows) => toProfileActivities(rows, DateTime.now()));
    });
