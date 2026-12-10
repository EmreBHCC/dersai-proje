enum AiUsageKind { request, image }

abstract interface class AiUsageGuard {
  void ensureAvailable(AiUsageKind kind, {int amount = 1});

  Future<void> record(AiUsageKind kind, {int amount = 1});
}
