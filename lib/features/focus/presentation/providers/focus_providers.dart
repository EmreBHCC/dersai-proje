import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/notification_providers.dart';
import '../../../../core/providers/shared_preferences_providers.dart';
import '../../../../core/services/notification_service.dart';
import '../../data/focus_stats_store.dart';
import '../../domain/models/focus_summary.dart';

final focusStatsStoreProvider = Provider<FocusStatsStore>((ref) {
  return FocusStatsStore(ref.watch(sharedPreferencesProvider));
});

class FocusStatsNotifier extends Notifier<Map<String, int>> {
  @override
  Map<String, int> build() => ref.watch(focusStatsStoreProvider).load();

  Future<void> addMinutes(int minutes) async {
    final now = DateTime.now();
    final key = DateTime(
      now.year,
      now.month,
      now.day,
    ).toIso8601String().split('T').first;
    final updated = {...state, key: (state[key] ?? 0) + minutes};
    state = updated;
    await ref.read(focusStatsStoreProvider).save(updated);
  }
}

final focusStatsProvider =
    NotifierProvider<FocusStatsNotifier, Map<String, int>>(
      FocusStatsNotifier.new,
    );

final focusSummaryProvider = Provider<FocusSummary>((ref) {
  return FocusSummary.fromMinutesByDay(
    ref.watch(focusStatsProvider),
    DateTime.now(),
  );
});

enum FocusPhase { idle, running, paused, finished }

class FocusTimerState {
  const FocusTimerState({
    required this.phase,
    required this.totalSeconds,
    required this.remainingSeconds,
  });

  final FocusPhase phase;
  final int totalSeconds;
  final int remainingSeconds;

  double get progress =>
      totalSeconds == 0 ? 0 : 1 - (remainingSeconds / totalSeconds);

  FocusTimerState copyWith({
    FocusPhase? phase,
    int? totalSeconds,
    int? remainingSeconds,
  }) {
    return FocusTimerState(
      phase: phase ?? this.phase,
      totalSeconds: totalSeconds ?? this.totalSeconds,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
    );
  }
}

class FocusTimerNotifier extends Notifier<FocusTimerState> {
  static const int defaultMinutes = 25;

  Timer? _ticker;
  DateTime? _endAt;

  @override
  FocusTimerState build() {
    ref.onDispose(() => _ticker?.cancel());
    return const FocusTimerState(
      phase: FocusPhase.idle,
      totalSeconds: defaultMinutes * 60,
      remainingSeconds: defaultMinutes * 60,
    );
  }

  void selectMinutes(int minutes) {
    if (state.phase == FocusPhase.running) return;
    state = FocusTimerState(
      phase: FocusPhase.idle,
      totalSeconds: minutes * 60,
      remainingSeconds: minutes * 60,
    );
  }

  Future<void> start() async {
    if (state.phase == FocusPhase.running) return;
    final remaining = state.phase == FocusPhase.finished
        ? state.totalSeconds
        : state.remainingSeconds;

    _endAt = DateTime.now().add(Duration(seconds: remaining));
    state = state.copyWith(
      phase: FocusPhase.running,
      remainingSeconds: remaining,
    );
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());

    await ref
        .read(notificationServiceProvider)
        .scheduleFocusEnd(
          title: 'Odak süren bitti',
          body: '${state.totalSeconds ~/ 60} dakikalık çalışmayı tamamladın.',
          when: _endAt!,
        );
  }

  Future<void> pause() async {
    if (state.phase != FocusPhase.running) return;
    _ticker?.cancel();
    _tick();
    if (state.phase == FocusPhase.running) {
      state = state.copyWith(phase: FocusPhase.paused);
    }
    await ref
        .read(notificationServiceProvider)
        .cancel(NotificationService.focusEndId);
  }

  Future<void> reset() async {
    _ticker?.cancel();
    state = FocusTimerState(
      phase: FocusPhase.idle,
      totalSeconds: state.totalSeconds,
      remainingSeconds: state.totalSeconds,
    );
    await ref
        .read(notificationServiceProvider)
        .cancel(NotificationService.focusEndId);
  }

  void _tick() {
    final endAt = _endAt;
    if (endAt == null) return;

    final remaining = endAt.difference(DateTime.now()).inSeconds;
    if (remaining <= 0) {
      _ticker?.cancel();
      state = state.copyWith(phase: FocusPhase.finished, remainingSeconds: 0);
      ref
          .read(focusStatsProvider.notifier)
          .addMinutes(state.totalSeconds ~/ 60);
      return;
    }
    state = state.copyWith(remainingSeconds: remaining);
  }
}

final focusTimerProvider =
    NotifierProvider<FocusTimerNotifier, FocusTimerState>(
      FocusTimerNotifier.new,
    );
