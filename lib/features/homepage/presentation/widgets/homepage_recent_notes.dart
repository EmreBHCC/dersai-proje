import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/routes/shell_tab_provider.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../courses/presentation/providers/add_course_providers.dart';
import '../../../notes/presentation/providers/note_providers.dart';
import '../mappers/recent_note_mapper.dart';
import 'recent_notes_section.dart';

class HomepageRecentNotes extends ConsumerWidget {
  const HomepageRecentNotes({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rowsAsync = ref.watch(recentNoteRowsProvider);
    final coursesById = ref.watch(coursesByIdProvider);
    final appColors = context.appColors;

    return RecentNotesSection(
      notes: rowsAsync.whenData(
        (rows) => toRecentNotes(
          rows,
          coursesById,
          appColors,
          context.dates,
          context.l10n.noteFallbackTitle,
          DateTime.now(),
        ),
      ),
      onSeeAll: () =>
          ref.read(shellTabRequestProvider.notifier).open(ShellTab.notes),
    );
  }
}
