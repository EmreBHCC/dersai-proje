import 'flashcard.dart';

class FlashcardDeck {
  const FlashcardDeck({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.cards,
    this.noteId,
  });

  factory FlashcardDeck.fromJson(Map<String, dynamic> json) {
    final rawCards = json['cards'] as List<dynamic>? ?? const [];
    return FlashcardDeck(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      noteId: json['note_id'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      cards: rawCards
          .whereType<Map<String, dynamic>>()
          .map(Flashcard.fromJson)
          .toList(),
    );
  }

  final String id;
  final String title;
  final String? noteId;
  final DateTime createdAt;
  final List<Flashcard> cards;

  int get masteredCount => cards.where((card) => card.isMastered).length;

  FlashcardDeck withCards(List<Flashcard> value) {
    return FlashcardDeck(
      id: id,
      title: title,
      noteId: noteId,
      createdAt: createdAt,
      cards: value,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'note_id': noteId,
      'created_at': createdAt.toIso8601String(),
      'cards': cards.map((card) => card.toJson()).toList(),
    };
  }
}
