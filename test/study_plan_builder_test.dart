import 'package:dersai/features/exams/domain/study_plan_builder.dart';
import 'package:dersai/features/notes/domain/models/note_item.dart';
import 'package:flutter_test/flutter_test.dart';

NoteItem _note(String id, String title) {
  return NoteItem(
    id: id,
    type: 'scanned_page',
    content: '# $title',
    createdAt: DateTime(2026, 1, 1),
  );
}

void main() {
  final now = DateTime(2026, 5, 10, 9);

  test('returns an empty plan when the exam is today or in the past', () {
    final plan = buildStudyPlan(
      examDate: DateTime(2026, 5, 10, 14),
      notes: [_note('a', 'Limit')],
      hasFlashcards: false,
      now: now,
    );

    expect(plan.isEmpty, isTrue);
  });

  test(
    'spreads notes across the days before the exam and ends with review',
    () {
      final plan = buildStudyPlan(
        examDate: DateTime(2026, 5, 14, 10),
        notes: [
          _note('a', 'Limit'),
          _note('b', 'Türev'),
          _note('c', 'İntegral'),
        ],
        hasFlashcards: true,
        now: now,
      );

      expect(plan.days.first, DateTime(2026, 5, 10));
      expect(plan.days.last, DateTime(2026, 5, 13));
      expect(plan.tasks.last.title, contains('son kez'));
      expect(
        plan.tasks.where((task) => task.title.contains('notunu tekrar et')),
        hasLength(3),
      );
      expect(
        plan.tasks.any((task) => task.title.contains('Bilgi kartlarıyla')),
        isTrue,
      );
    },
  );

  test('keeps a single review task when the course has no notes', () {
    final plan = buildStudyPlan(
      examDate: DateTime(2026, 5, 12),
      notes: const [],
      hasFlashcards: false,
      now: now,
    );

    expect(plan.tasks, hasLength(1));
    expect(plan.tasks.single.title, contains('gözden geçir'));
  });
}
