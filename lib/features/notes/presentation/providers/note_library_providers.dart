import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/shared_preferences_providers.dart';
import '../../domain/models/note_item.dart';
import 'note_providers.dart';

final allNotesProvider = FutureProvider.autoDispose<List<NoteItem>>((
  ref,
) async {
  final rows = await ref.watch(noteRepositoryProvider).fetchAllNotes();
  return rows.map(NoteItem.fromRow).toList();
});

final noteItemProvider = Provider.autoDispose.family<NoteItem?, String>((
  ref,
  noteId,
) {
  final notes = ref.watch(allNotesProvider).valueOrNull ?? const [];
  for (final note in notes) {
    if (note.id == noteId) return note;
  }
  return null;
});

class NotePinsNotifier extends Notifier<Set<String>> {
  static const String _key = 'pinned_note_ids';

  @override
  Set<String> build() {
    final stored = ref.watch(sharedPreferencesProvider).getStringList(_key);
    return {...?stored};
  }

  Future<void> toggle(String noteId) async {
    final updated = {...state};
    if (!updated.remove(noteId)) updated.add(noteId);
    state = updated;
    await ref
        .read(sharedPreferencesProvider)
        .setStringList(_key, updated.toList());
  }
}

final notePinsProvider = NotifierProvider<NotePinsNotifier, Set<String>>(
  NotePinsNotifier.new,
);
