import '../../../core/network/llm_client.dart';
import '../../../core/network/llm_exception.dart';
import '../domain/models/flashcard.dart';

class FlashcardGenerationService {
  const FlashcardGenerationService(this._client);

  final LlmClient _client;

  static const String _system =
      'Sen öğrencilere yardım eden bir ders asistanısın. Sana bir ders notu '
      'verilir. Bu nottan, konuyu tekrar etmeye yarayan 6 ile 10 arasında '
      'bilgi kartı üret. Her kartın "front" alanı kısa bir soru veya kavram, '
      '"back" alanı ise net ve kısa cevabı olsun. Yalnızca notta geçen '
      'bilgiyi kullan. Tüm çıktı Türkçe olsun. Yanıtın yalnızca şu biçimde '
      'tek bir JSON nesnesi olsun: {"cards":[{"front":"...","back":"..."}]}';

  Future<List<Flashcard>> generate(String noteContent) async {
    final json = await _client.completeJson(
      system: _system,
      user: 'Ders notu:\n\n$noteContent',
    );

    final raw = json['cards'];
    if (raw is! List<dynamic>) {
      throw const LlmException('Kartlar oluşturulamadı. Tekrar dene.');
    }

    final stamp = DateTime.now().microsecondsSinceEpoch;
    final cards = <Flashcard>[];
    for (final item in raw) {
      if (item is! Map<String, dynamic>) continue;
      final front = (item['front'] as String? ?? '').trim();
      final back = (item['back'] as String? ?? '').trim();
      if (front.isEmpty || back.isEmpty) continue;
      cards.add(
        Flashcard(id: '$stamp-${cards.length}', front: front, back: back),
      );
    }

    if (cards.isEmpty) {
      throw const LlmException('Bu nottan kart üretilemedi. Tekrar dene.');
    }
    return cards;
  }
}
