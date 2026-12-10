import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/course_repository.dart';
import '../../domain/models/course_model.dart';

final courseRepositoryProvider = Provider<CourseRepository>((ref) {
  return const CourseRepository();
});

final myCoursesProvider = FutureProvider<List<CourseModel>>((ref) async {
  final repository = ref.watch(courseRepositoryProvider);
  return repository.fetchCourses();
});

final coursesByIdProvider = Provider<Map<String, CourseModel>>((ref) {
  final courses = ref.watch(myCoursesProvider).valueOrNull ?? const [];
  return {
    for (final course in courses)
      if (course.id != null) course.id!: course,
  };
});
