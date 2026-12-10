import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/ai_usage_limits.dart';
import '../network/ai_usage_guard.dart';
import '../network/llm_exception.dart';
import '../services/ai_usage_store.dart';
import 'shared_preferences_providers.dart';

final aiUsageStoreProvider = Provider<AiUsageStore>((ref) {
  return AiUsageStore(ref.watch(sharedPreferencesProvider));
});

class AiUsageNotifier extends Notifier<AiUsageSnapshot>
    implements AiUsageGuard {
  @override
  AiUsageSnapshot build() =>
      ref.watch(aiUsageStoreProvider).load(DateTime.now());

  static int limitOf(AiUsageKind kind) => switch (kind) {
    AiUsageKind.request => AiUsageLimits.dailyRequests,
    AiUsageKind.image => AiUsageLimits.dailyImages,
  };

  AiUsageSnapshot _current() {
    final today = AiUsageStore.dayKeyOf(DateTime.now());
    if (state.day != today) {
      state = AiUsageSnapshot(day: today, requests: 0, images: 0);
    }
    return state;
  }

  int remaining(AiUsageKind kind) {
    final left = limitOf(kind) - _current().countOf(kind);
    return left < 0 ? 0 : left;
  }

  @override
  void ensureAvailable(AiUsageKind kind, {int amount = 1}) {
    final left = remaining(kind);
    if (amount <= left) return;

    throw LlmException(switch (kind) {
      AiUsageKind.request =>
        'Bugünkü yapay zeka kullanım hakkın doldu '
            '(${AiUsageLimits.dailyRequests}/${AiUsageLimits.dailyRequests}). '
            'Yarın yenilenecek.',
      AiUsageKind.image when left == 0 =>
        'Bugünkü görsel tarama hakkın doldu '
            '(${AiUsageLimits.dailyImages}/${AiUsageLimits.dailyImages}). '
            'Yarın yenilenecek.',
      AiUsageKind.image =>
        'Bugün en fazla $left sayfa daha tarayabilirsin. '
            'Sayfa sayısını azaltıp tekrar dene.',
    });
  }

  @override
  Future<void> record(AiUsageKind kind, {int amount = 1}) async {
    state = _current().add(kind, amount);
    await ref.read(aiUsageStoreProvider).save(state);
  }
}

final aiUsageProvider = NotifierProvider<AiUsageNotifier, AiUsageSnapshot>(
  AiUsageNotifier.new,
);
