import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../courses/domain/models/course_model.dart';
import '../../../courses/presentation/mappers/course_display_mapper.dart';
import '../../../courses/presentation/providers/add_course_providers.dart';
import '../../domain/models/note_item.dart';
import '../providers/note_library_providers.dart';
import '../widgets/note_list_tile.dart';
import 'note_detail_screen.dart';
import '../../../../core/utils/error_messages.dart';

class NotesScreen extends ConsumerStatefulWidget {
  const NotesScreen({super.key});

  @override
  ConsumerState<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends ConsumerState<NotesScreen> {
  String _query = '';
  String? _courseId;

  List<NoteItem> _visible(List<NoteItem> notes, Set<String> pinned) {
    final query = _query.trim().toLowerCase();
    final filtered = notes.where((note) {
      if (_courseId != null && note.courseId != _courseId) return false;
      return query.isEmpty || note.content.toLowerCase().contains(query);
    }).toList();

    filtered.sort((a, b) {
      final pinnedOrder =
          (pinned.contains(b.id) ? 1 : 0) - (pinned.contains(a.id) ? 1 : 0);
      return pinnedOrder != 0
          ? pinnedOrder
          : b.createdAt.compareTo(a.createdAt);
    });
    return filtered;
  }

  void _open(NoteItem note) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => NoteDetailScreen(noteId: note.id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final notesAsync = ref.watch(allNotesProvider);
    final pinned = ref.watch(notePinsProvider);
    final coursesById = ref.watch(coursesByIdProvider);
    final appColors = context.appColors;

    return Scaffold(
      appBar: AppBar(title: const Text('Notlarım')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                AppSpacing.sm,
                AppSpacing.screenPadding,
                AppSpacing.sm,
              ),
              child: AppTextField(
                hintText: 'Notlarda ara',
                icon: Icons.search_rounded,
                clearable: true,
                textInputAction: TextInputAction.search,
                onChanged: (value) => setState(() => _query = value),
              ),
            ),
            _CourseFilterBar(
              courses: coursesById.values.toList(),
              selectedId: _courseId,
              onSelected: (id) => setState(() => _courseId = id),
            ),
            Expanded(
              child: notesAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(
                  child: Text(
                    'Notlar yüklenemedi. ${describeError(error, context.l10n)}',
                    style: AppTextStyles.body(appColors.textSecondary),
                  ),
                ),
                data: (notes) {
                  final visible = _visible(notes, pinned);
                  if (visible.isEmpty) {
                    return Center(
                      child: Text(
                        notes.isEmpty
                            ? 'Henüz notun yok.'
                            : 'Aramana uyan not bulunamadı.',
                        style: AppTextStyles.body(appColors.textSecondary),
                      ),
                    );
                  }
                  return ListView.separated(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.screenPadding,
                      AppSpacing.sm,
                      AppSpacing.screenPadding,
                      AppSpacing.xl,
                    ),
                    itemCount: visible.length,
                    separatorBuilder: (_, _) => SizedBox(height: AppSpacing.sm),
                    itemBuilder: (context, index) {
                      final note = visible[index];
                      return NoteListTile(
                        note: note,
                        color: courseColorFor(
                          note.courseId ?? note.id,
                          appColors,
                        ),
                        courseName: coursesById[note.courseId]?.dersAdi,
                        pinned: pinned.contains(note.id),
                        onTap: () => _open(note),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CourseFilterBar extends StatelessWidget {
  const _CourseFilterBar({
    required this.courses,
    required this.selectedId,
    required this.onSelected,
  });

  final List<CourseModel> courses;
  final String? selectedId;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    if (courses.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 44.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
        children: [
          _FilterChip(
            label: 'Tümü',
            selected: selectedId == null,
            onTap: () => onSelected(null),
          ),
          for (final course in courses)
            _FilterChip(
              label: course.dersAdi,
              selected: selectedId == course.id,
              onTap: () => onSelected(course.id),
            ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.only(right: AppSpacing.sm),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        showCheckmark: false,
        side: BorderSide.none,
        selectedColor: theme.colorScheme.primary,
        backgroundColor: appColors.surfaceMuted,
        labelStyle: AppTextStyles.metadata(
          selected ? Colors.white : appColors.textSecondary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
      ),
    );
  }
}
