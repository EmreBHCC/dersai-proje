import 'dart:io';

import '../../../../core/network/ai_usage_guard.dart';
import '../../../../core/network/llm_client.dart';
import '../../domain/models/generated_note.dart';
import '../../domain/models/note_generation_exception.dart';
import '../../domain/models/note_generation_request.dart';
import 'note_generation_prompt.dart';
import 'ocr_service.dart';

class NoteGenerationService {
  NoteGenerationService(this._client, this._usageGuard)
    : _ocrService = OcrService();

  final LlmClient _client;
  final AiUsageGuard _usageGuard;
  final OcrService _ocrService;

  Future<GeneratedNote> generate(NoteGenerationRequest request) async {
    final pageCount = request.imageFiles.length;
    _usageGuard.ensureAvailable(AiUsageKind.image, amount: pageCount);
    final text = await _recognizePages(request.imageFiles);
    if (text.trim().isEmpty) {
      throw const NoteGenerationException(
        'Görselde okunabilir bir yazı bulunamadı. Daha net bir fotoğraf '
        'çekmeyi dene.',
      );
    }

    final json = await _client.completeJson(
      system: NoteGenerationPrompt.system,
      user: NoteGenerationPrompt.userMessage(text),
    );

    final note = GeneratedNote.fromJson(json);
    if (note.title.isEmpty || note.sections.isEmpty) {
      throw const NoteGenerationException(
        'Model beklenen formatta bir not üretemedi. Tekrar dene.',
      );
    }
    await _usageGuard.record(AiUsageKind.image, amount: pageCount);
    return note;
  }

  Future<String> _recognizePages(List<File> files) async {
    final pages = <String>[];
    for (final file in files) {
      pages.add(await _ocrService.recognizeText(file));
    }
    if (pages.length == 1) return pages.first;

    return [
      for (var index = 0; index < pages.length; index++)
        if (pages[index].trim().isNotEmpty)
          'Sayfa ${index + 1}:\n${pages[index]}',
    ].join('\n\n');
  }
}
