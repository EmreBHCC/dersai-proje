import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/app_locale_provider.dart';
import '../../../../core/providers/clock_provider.dart';
import '../../../auth/presentation/providers/user_session_provider.dart';
import '../../../courses/presentation/providers/add_course_providers.dart';
import '../../../exams/domain/models/exam_model.dart';
import '../../../exams/presentation/providers/add_exam_providers.dart';
import '../mappers/greeting_mapper.dart';

final userFirstNameProvider = Provider<String>((ref) {
  final session = ref.watch(userSessionProvider);
  return session?.firstName ??
      ref.watch(appLocalizationsProvider).studentFallbackName;
});

final greetingProvider = Provider<String>((ref) {
  final now = ref.watch(minuteClockProvider).valueOrNull ?? DateTime.now();
  return greetingFor(now, ref.watch(appLocalizationsProvider));
});

final userFullNameProvider = Provider<String>((ref) {
  final session = ref.watch(userSessionProvider);
  return session?.fullName ??
      ref.watch(appLocalizationsProvider).studentFallbackName;
});

final todaysCoursesSubtitleProvider = Provider<String>((ref) {
  final courses = ref.watch(myCoursesProvider).valueOrNull;
  if (courses == null) return '';

  final today = ref.watch(minuteClockProvider).valueOrNull ?? DateTime.now();
  final count = courses.where((course) => course.isHeldOn(today)).length;
  return ref.watch(appLocalizationsProvider).homeTodaysCourses(count);
});

final nearestExamProvider = Provider<AsyncValue<ExamModel?>>((ref) {
  return ref.watch(myExamsProvider).whenData((exams) {
    final now = DateTime.now();
    for (final exam in exams) {
      if (exam.tarihSaat.isAfter(now)) return exam;
    }
    return null;
  });
});
