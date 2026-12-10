import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class FocusStatsStore {
  const FocusStatsStore(this._preferences);

  static const String _key = 'focus_minutes_by_day';

  final SharedPreferences _preferences;

  Map<String, int> load() {
    final raw = _preferences.getString(_key);
    if (raw == null) return const {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return const {};
      return {
        for (final entry in decoded.entries)
          if (entry.value is int) entry.key: entry.value as int,
      };
    } on FormatException {
      return const {};
    }
  }

  Future<void> save(Map<String, int> minutesByDay) {
    return _preferences.setString(_key, jsonEncode(minutesByDay));
  }
}
