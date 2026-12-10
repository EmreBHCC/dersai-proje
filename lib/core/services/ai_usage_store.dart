import 'package:shared_preferences/shared_preferences.dart';

import '../network/ai_usage_guard.dart';

class AiUsageSnapshot {
  const AiUsageSnapshot({
    required this.day,
    required this.requests,
    required this.images,
  });

  final String day;
  final int requests;
  final int images;

  int countOf(AiUsageKind kind) => switch (kind) {
    AiUsageKind.request => requests,
    AiUsageKind.image => images,
  };

  AiUsageSnapshot add(AiUsageKind kind, int amount) => AiUsageSnapshot(
    day: day,
    requests: kind == AiUsageKind.request ? requests + amount : requests,
    images: kind == AiUsageKind.image ? images + amount : images,
  );
}

class AiUsageStore {
  const AiUsageStore(this._preferences);

  final SharedPreferences _preferences;

  static const String _dayKey = 'ai_usage_day';
  static const String _requestsKey = 'ai_usage_requests';
  static const String _imagesKey = 'ai_usage_images';

  static String dayKeyOf(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  AiUsageSnapshot load(DateTime now) {
    final today = dayKeyOf(now);
    if (_preferences.getString(_dayKey) != today) {
      return AiUsageSnapshot(day: today, requests: 0, images: 0);
    }
    return AiUsageSnapshot(
      day: today,
      requests: _preferences.getInt(_requestsKey) ?? 0,
      images: _preferences.getInt(_imagesKey) ?? 0,
    );
  }

  Future<void> save(AiUsageSnapshot snapshot) async {
    await _preferences.setString(_dayKey, snapshot.day);
    await _preferences.setInt(_requestsKey, snapshot.requests);
    await _preferences.setInt(_imagesKey, snapshot.images);
  }
}
