import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/llm_providers.dart';
import '../../../../core/providers/shared_preferences_providers.dart';
import '../../data/flashcard_generation_service.dart';
import '../../data/flashcard_store.dart';
import '../../domain/models/flashcard.dart';
import '../../domain/models/flashcard_deck.dart';

final flashcardStoreProvider = Provider<FlashcardStore>((ref) {
  return FlashcardStore(ref.watch(sharedPreferencesProvider));
});

final flashcardGenerationServiceProvider = Provider<FlashcardGenerationService>(
  (ref) => FlashcardGenerationService(ref.watch(llmClientProvider)),
);

class FlashcardDecksNotifier extends Notifier<List<FlashcardDeck>> {
  @override
  List<FlashcardDeck> build() {
    final decks = ref.watch(flashcardStoreProvider).load();
    return [...decks]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<FlashcardDeck> addDeck({
    required String title,
    required List<Flashcard> cards,
    String? noteId,
  }) async {
    final deck = FlashcardDeck(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      noteId: noteId,
      createdAt: DateTime.now(),
      cards: cards,
    );
    await _persist([deck, ...state]);
    return deck;
  }

  Future<FlashcardDeck> generateFromNote({
    required String noteId,
    required String title,
    required String content,
  }) async {
    final cards = await ref
        .read(flashcardGenerationServiceProvider)
        .generate(content);
    return addDeck(title: title, cards: cards, noteId: noteId);
  }

  Future<void> deleteDeck(String deckId) {
    return _persist(state.where((deck) => deck.id != deckId).toList());
  }

  Future<void> rateCard({
    required String deckId,
    required String cardId,
    required bool known,
  }) {
    return _persist([
      for (final deck in state)
        if (deck.id == deckId)
          deck.withCards([
            for (final card in deck.cards)
              if (card.id == cardId)
                card.withBox(known ? card.box + 1 : Flashcard.minBox)
              else
                card,
          ])
        else
          deck,
    ]);
  }

  Future<void> _persist(List<FlashcardDeck> decks) async {
    state = decks;
    await ref.read(flashcardStoreProvider).save(decks);
  }
}

final flashcardDecksProvider =
    NotifierProvider<FlashcardDecksNotifier, List<FlashcardDeck>>(
      FlashcardDecksNotifier.new,
    );

final flashcardDeckProvider = Provider.family<FlashcardDeck?, String>((
  ref,
  deckId,
) {
  final decks = ref.watch(flashcardDecksProvider);
  for (final deck in decks) {
    if (deck.id == deckId) return deck;
  }
  return null;
});
