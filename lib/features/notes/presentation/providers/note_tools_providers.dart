import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/llm_providers.dart';
import '../../data/services/note_ai_service.dart';
import '../../data/services/note_export_service.dart';

final noteAiServiceProvider = Provider<NoteAiService>((ref) {
  return NoteAiService(ref.watch(llmClientProvider));
});

final noteExportServiceProvider = Provider<NoteExportService>((ref) {
  return const NoteExportService();
});
