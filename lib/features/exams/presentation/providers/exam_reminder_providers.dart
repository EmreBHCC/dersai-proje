import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/notification_providers.dart';
import '../../../courses/presentation/providers/add_course_providers.dart';
import 'add_exam_providers.dart';

const int _defaultReminderMinutes = 60;
const int _dayBeforeHour = 20;

final examReminderSyncProvider = FutureProvider<void>((ref) async {
  final exams = await ref.watch(myExamsProvider.future);
  final coursesById = ref.watch(coursesByIdProvider);
  final notifications = ref.read(notificationServiceProvider);
  final now = DateTime.now();

  for (final exam in exams) {
    final examId = exam.id;
    if (examId == null || !exam.tarihSaat.isAfter(now)) continue;

    final baseId = examId.hashCode & 0x3fffffff;
    final courseName = coursesById[exam.dersId]?.dersAdi;
    final subject = courseName == null
        ? exam.sinavAdi
        : '${exam.sinavAdi} · $courseName';
    final minutes = exam.hatirlatmaDakika ?? _defaultReminderMinutes;

    await notifications.scheduleExamReminder(
      id: baseId,
      title: 'Sınav yaklaşıyor',
      body: '$subject $minutes dakika sonra başlıyor.',
      when: exam.tarihSaat.subtract(Duration(minutes: minutes)),
    );

    final dayBefore = DateTime(
      exam.tarihSaat.year,
      exam.tarihSaat.month,
      exam.tarihSaat.day - 1,
      _dayBeforeHour,
    );
    await notifications.scheduleExamReminder(
      id: baseId + 1,
      title: 'Yarın sınavın var',
      body: '$subject için son tekrarını yapmayı unutma.',
      when: dayBefore,
    );
  }
});
