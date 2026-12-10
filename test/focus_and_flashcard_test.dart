import 'package:dersai/features/flashcards/domain/models/flashcard.dart';
import 'package:dersai/features/flashcards/domain/models/flashcard_deck.dart';
import 'package:dersai/features/focus/domain/models/focus_summary.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FocusSummary', () {
    test('splits minutes into today, this week and total', () {
      final now = DateTime(2026, 5, 13, 12);
      final summary = FocusSummary.fromMinutesByDay({
        '2026-05-13': 25,
        '2026-05-11': 45,
        '2026-05-04': 60,
      }, now);

      expect(summary.todayMinutes, 25);
      expect(summary.weekMinutes, 70);
      expect(summary.totalMinutes, 130);
    });
  });

  group('Flashcard', () {
    test('promotes up to the highest box and resets on failure', () {
      const card = Flashcard(id: '1', front: 'Soru', back: 'Cevap');

      expect(card.withBox(card.box + 1).box, 2);
      expect(card.withBox(99).box, Flashcard.maxBox);
      expect(card.withBox(99).isMastered, isTrue);
      expect(card.withBox(99).withBox(Flashcard.minBox).isMastered, isFalse);
    });

    test('deck survives a json round trip', () {
      final deck = FlashcardDeck(
        id: 'd',
        title: 'Limit',
        noteId: 'n',
        createdAt: DateTime(2026, 5, 1),
        cards: const [Flashcard(id: '1', front: 'A', back: 'B', box: 2)],
      );

      final restored = FlashcardDeck.fromJson(deck.toJson());

      expect(restored.title, 'Limit');
      expect(restored.cards.single.box, 2);
      expect(restored.masteredCount, 0);
    });
  });
}
