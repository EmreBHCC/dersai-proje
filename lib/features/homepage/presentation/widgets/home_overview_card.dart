import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_theme_extension.dart';
import '../../../courses/presentation/providers/add_course_providers.dart';
import '../../../exams/domain/models/exam_model.dart';
import '../../../exams/presentation/mappers/exam_display_mapper.dart';
import '../../../exams/presentation/providers/add_exam_providers.dart';
import '../../../exams/presentation/screens/add_exam_screen.dart';
import '../../../exams/presentation/screens/exam_detail_screen.dart';
import '../providers/homepage_providers.dart';
import 'next_exam_panel.dart';

class HomeOverviewCard extends ConsumerWidget {
  const HomeOverviewCard({super.key});

  Future<void> _openExam(
    BuildContext context,
    WidgetRef ref,
    ExamModel? exam,
  ) async {
    final navigator = Navigator.of(context);
    if (exam == null) {
      await navigator.push(
        MaterialPageRoute(builder: (_) => const AddExamScreen()),
      );
      ref.invalidate(myExamsProvider);
      return;
    }
    final displayExam = toDisplayExam(
      exam,
      ref.read(coursesByIdProvider),
      context.appColors,
    );
    await navigator.push(
      MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: displayExam)),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coursesById = ref.watch(coursesByIdProvider);

    return NextExamPanel(
      exam: ref.watch(nearestExamProvider),
      courseName: (exam) => coursesById[exam.dersId]?.dersAdi,
      onTap: (exam) => _openExam(context, ref, exam),
    );
  }
}
