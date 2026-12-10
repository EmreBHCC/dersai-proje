import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/models/flashcard_deck.dart';

class FlashcardStore {
  const FlashcardStore(this._preferences);

  static const String _key = 'flashcard_decks';

  final SharedPreferences _preferences;

  List<FlashcardDeck> load() {
    final raw = _preferences.getString(_key);
    if (raw == null) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List<dynamic>) return const [];
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(FlashcardDeck.fromJson)
          .toList();
    } on FormatException {
      return const [];
    }
  }

  Future<void> save(List<FlashcardDeck> decks) {
    return _preferences.setString(
      _key,
      jsonEncode(decks.map((deck) => deck.toJson()).toList()),
    );
  }
}
