import '../../../../core/network/llm_client.dart';

enum NoteAiAction {
  summarize('Özetle', 'Özet'),
  simplify('Basitçe Anlat', 'Basit Anlatım'),
  quiz('Soru Üret', 'Çalışma Soruları');

  const NoteAiAction(this.label, this.resultTitle);

  final String label;
  final String resultTitle;
}

class NoteAiService {
  const NoteAiService(this._client);

  final LlmClient _client;

  static const String _baseSystem =
      'Sen öğrencilere yardım eden bir ders asistanısın. Sana bir ders notu '
      'verilir. Yalnızca notta geçen bilgiye dayan, bilgi uydurma. Çıktıyı '
      'Türkçe ve Markdown biçiminde yaz: başlıklar için "##", maddeler için '
      '"-", vurgu için "**kalın**" kullan.';

  Future<String> run(NoteAiAction action, String noteContent) {
    return _client.complete(
      system: '$_baseSystem ${_instruction(action)}',
      user: 'Ders notu:\n\n$noteContent',
    );
  }

  String _instruction(NoteAiAction action) {
    return switch (action) {
      NoteAiAction.summarize =>
        'Görevin: notu kısa bir giriş cümlesi ve en fazla 6 maddelik '
            'özetle sunmak.',
      NoteAiAction.simplify =>
        'Görevin: notu lise düzeyinde, sade bir dille ve günlük hayattan '
            'benzetmelerle anlatmak.',
      NoteAiAction.quiz =>
        'Görevin: notu ölçen 5 çalışma sorusu yazmak. Önce soruları '
            'numaralandır, sonra "## Cevaplar" başlığı altında kısa cevapları '
            'ver.',
    };
  }
}
