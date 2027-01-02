import 'package:dersai/core/constants/ai_usage_limits.dart';
import 'package:dersai/core/network/ai_usage_guard.dart';
import 'package:dersai/core/network/llm_exception.dart';
import 'package:dersai/core/providers/ai_usage_providers.dart';
import 'package:dersai/core/providers/shared_preferences_providers.dart';
import 'package:dersai/core/services/ai_usage_store.dart';
import 'package:dersai/features/homepage/presentation/mappers/greeting_mapper.dart';
import 'package:dersai/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ProviderContainer> _container(Map<String, Object> values) async {
  SharedPreferences.setMockInitialValues(values);
  final preferences = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  group('greetingFor', () {
    test('follows the time of day', () {
      String at(int hour) => greetingFor(
        DateTime(2026, 1, 1, hour),
        lookupAppLocalizations(const Locale('tr')),
      );

      expect(at(4), 'İyi geceler');
      expect(at(5), 'Günaydın');
      expect(at(11), 'Günaydın');
      expect(at(12), 'İyi günler');
      expect(at(17), 'İyi günler');
      expect(at(18), 'İyi akşamlar');
      expect(at(21), 'İyi akşamlar');
      expect(at(22), 'İyi geceler');
    });
  });

  group('AiUsageNotifier', () {
    test('blocks requests after the daily limit', () async {
      final container = await _container({});
      final usage = container.read(aiUsageProvider.notifier);

      for (var i = 0; i < AiUsageLimits.dailyRequests; i++) {
        usage.ensureAvailable(AiUsageKind.request);
        await usage.record(AiUsageKind.request);
      }

      expect(
        () => usage.ensureAvailable(AiUsageKind.request),
        throwsA(isA<LlmException>()),
      );
      expect(usage.remaining(AiUsageKind.image), AiUsageLimits.dailyImages);
    });

    test('rejects a scan with more pages than remain', () async {
      final container = await _container({});
      final usage = container.read(aiUsageProvider.notifier);
      await usage.record(
        AiUsageKind.image,
        amount: AiUsageLimits.dailyImages - 2,
      );

      usage.ensureAvailable(AiUsageKind.image, amount: 2);
      expect(
        () => usage.ensureAvailable(AiUsageKind.image, amount: 3),
        throwsA(isA<LlmException>()),
      );
    });

    test('starts fresh on a new day', () async {
      final container = await _container({
        'ai_usage_day': '2000-01-01',
        'ai_usage_requests': AiUsageLimits.dailyRequests,
        'ai_usage_images': AiUsageLimits.dailyImages,
      });
      final usage = container.read(aiUsageProvider.notifier);

      expect(usage.remaining(AiUsageKind.request), AiUsageLimits.dailyRequests);
      expect(usage.remaining(AiUsageKind.image), AiUsageLimits.dailyImages);
    });

    test('persists usage for the same day', () async {
      final today = AiUsageStore.dayKeyOf(DateTime.now());
      final container = await _container({
        'ai_usage_day': today,
        'ai_usage_requests': 7,
      });

      expect(container.read(aiUsageProvider).requests, 7);
    });
  });
}
