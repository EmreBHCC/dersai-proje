import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/shared_preferences_providers.dart';

class AppTourCompletionNotifier extends Notifier<bool> {
  static const String _storageKey = 'app_tour_completed';

  @override
  bool build() {
    return ref.read(sharedPreferencesProvider).getBool(_storageKey) ?? false;
  }

  Future<void> markCompleted() async {
    state = true;
    await ref.read(sharedPreferencesProvider).setBool(_storageKey, true);
  }
}

final appTourCompletedProvider =
    NotifierProvider<AppTourCompletionNotifier, bool>(
      AppTourCompletionNotifier.new,
    );

class AppTourReplayNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void request() => state++;
}

final appTourReplayRequestProvider =
    NotifierProvider<AppTourReplayNotifier, int>(AppTourReplayNotifier.new);
