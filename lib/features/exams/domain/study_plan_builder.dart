import '../../notes/domain/models/note_item.dart';
import 'models/study_plan.dart';

StudyPlan buildStudyPlan({
  required DateTime examDate,
  required List<NoteItem> notes,
  required bool hasFlashcards,
  required DateTime now,
}) {
  final today = DateTime(now.year, now.month, now.day);
  final examDay = DateTime(examDate.year, examDate.month, examDate.day);
  final dayCount = examDay.difference(today).inDays;
  if (dayCount < 1) return const StudyPlan(tasks: []);

  final days = [
    for (var offset = 0; offset < dayCount; offset++)
      today.add(Duration(days: offset)),
  ];
  final reviewDay = days.last;
  final studyDays = days.length > 1 ? days.sublist(0, days.length - 1) : days;

  final tasks = <StudyTask>[];
  for (var index = 0; index < notes.length; index++) {
    final day = studyDays[index * studyDays.length ~/ notes.length];
    final note = notes[index];
    tasks.add(
      StudyTask(
        id: '${note.id}:${_key(day)}',
        date: day,
        title: '"${note.title}" notunu tekrar et',
      ),
    );
  }

  if (hasFlashcards && days.length > 1) {
    final day = days[days.length - 2];
    tasks.add(
      StudyTask(
        id: 'flashcards:${_key(day)}',
        date: day,
        title: 'Bilgi kartlarıyla kendini sına',
      ),
    );
  }

  tasks.add(
    StudyTask(
      id: 'review:${_key(reviewDay)}',
      date: reviewDay,
      title: 'Tüm notları son kez gözden geçir',
    ),
  );

  tasks.sort((a, b) => a.date.compareTo(b.date));
  return StudyPlan(tasks: tasks);
}

String _key(DateTime day) => day.toIso8601String().split('T').first;
