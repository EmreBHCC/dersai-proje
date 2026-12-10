import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/llm_client.dart';
import 'ai_usage_providers.dart';
import 'http_providers.dart';

final llmClientProvider = Provider<LlmClient>((ref) {
  return LlmClient(
    ref.watch(httpClientProvider),
    usageGuard: ref.watch(aiUsageProvider.notifier),
  );
});
