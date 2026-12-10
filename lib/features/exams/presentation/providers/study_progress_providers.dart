import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/shared_preferences_providers.dart';

class StudyProgressNotifier extends FamilyNotifier<Set<String>, String> {
  String get _key => 'study_done_$arg';

  @override
  Set<String> build(String examId) {
    final stored = ref.watch(sharedPreferencesProvider).getStringList(_key);
    return {...?stored};
  }

  Future<void> toggle(String taskId) async {
    final updated = {...state};
    if (!updated.remove(taskId)) updated.add(taskId);
    state = updated;
    await ref
        .read(sharedPreferencesProvider)
        .setStringList(_key, updated.toList());
  }
}

final studyProgressProvider =
    NotifierProvider.family<StudyProgressNotifier, Set<String>, String>(
      StudyProgressNotifier.new,
    );
