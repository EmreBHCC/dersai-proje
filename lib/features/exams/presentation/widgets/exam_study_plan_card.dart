import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/utils/turkish_date_formatter.dart';
import '../../../flashcards/presentation/providers/flashcard_providers.dart';
import '../../../notes/domain/models/note_item.dart';
import '../../../notes/presentation/providers/note_library_providers.dart';
import '../../domain/models/exam.dart';
import '../../domain/models/study_plan.dart';
import '../../domain/study_plan_builder.dart';
import '../providers/study_progress_providers.dart';

class ExamStudyPlanCard extends ConsumerWidget {
  const ExamStudyPlanCard({super.key, required this.exam});

  final Exam exam;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allNotes = ref.watch(allNotesProvider).valueOrNull ?? const [];
    final decks = ref.watch(flashcardDecksProvider);
    final done = ref.watch(studyProgressProvider(exam.id));

    final courseNotes = allNotes
        .where((note) => note.courseId == exam.courseId)
        .toList();
    final courseNoteIds = {for (final NoteItem note in courseNotes) note.id};
    final plan = buildStudyPlan(
      examDate: exam.date,
      notes: courseNotes,
      hasFlashcards: decks.any((deck) => courseNoteIds.contains(deck.noteId)),
      now: DateTime.now(),
    );

    return _PlanContainer(
      child: plan.isEmpty
          ? const _PlanMessage(
              message: 'Çalışma planı için sınava en az bir gün olmalı.',
            )
          : _PlanBody(
              plan: plan,
              done: done,
              onToggle: (taskId) => ref
                  .read(studyProgressProvider(exam.id).notifier)
                  .toggle(taskId),
            ),
    );
  }
}

class _PlanContainer extends StatelessWidget {
  const _PlanContainer({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: appColors.border),
      ),
      child: child,
    );
  }
}

class _PlanMessage extends StatelessWidget {
  const _PlanMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Text(
      message,
      style: AppTextStyles.body(context.appColors.textSecondary),
    );
  }
}

class _PlanBody extends StatelessWidget {
  const _PlanBody({
    required this.plan,
    required this.done,
    required this.onToggle,
  });

  final StudyPlan plan;
  final Set<String> done;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final completed = plan.tasks.where((task) => done.contains(task.id)).length;
    final today = DateTime.now();
    final todayDay = DateTime(today.year, today.month, today.day);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Çalışma Planı',
                style: AppTextStyles.cardTitle(theme.colorScheme.onSurface),
              ),
            ),
            Text(
              '$completed/${plan.tasks.length}',
              style: AppTextStyles.metadata(theme.colorScheme.primary),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.sm),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: LinearProgressIndicator(
            value: completed / plan.tasks.length,
            minHeight: 6.h,
            backgroundColor: appColors.surfaceMuted,
          ),
        ),
        for (final day in plan.days) ...[
          SizedBox(height: AppSpacing.md),
          Text(
            day == todayDay
                ? 'Bugün'
                : '${day.day} ${TurkishDateFormatter.monthName(day)} ${TurkishDateFormatter.weekdayShort(day)}',
            style: AppTextStyles.metadata(
              day == todayDay
                  ? theme.colorScheme.primary
                  : appColors.textTertiary,
            ),
          ),
          for (final task in plan.tasksOn(day))
            _TaskRow(
              task: task,
              checked: done.contains(task.id),
              onToggle: () => onToggle(task.id),
            ),
        ],
      ],
    );
  }
}

class _TaskRow extends StatelessWidget {
  const _TaskRow({
    required this.task,
    required this.checked,
    required this.onToggle,
  });

  final StudyTask task;
  final bool checked;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return InkWell(
      onTap: onToggle,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 6.h),
        child: Row(
          children: [
            Icon(
              checked
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              size: 22.sp,
              color: checked
                  ? theme.colorScheme.primary
                  : appColors.textTertiary,
            ),
            SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                task.title,
                style:
                    AppTextStyles.body(
                      checked
                          ? appColors.textTertiary
                          : theme.colorScheme.onSurface,
                    ).copyWith(
                      decoration: checked ? TextDecoration.lineThrough : null,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
