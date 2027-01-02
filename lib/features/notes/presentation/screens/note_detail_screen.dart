import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/utils/error_messages.dart';
import '../../../courses/presentation/mappers/course_display_mapper.dart';
import '../../../courses/presentation/providers/add_course_providers.dart';
import '../../../flashcards/presentation/providers/flashcard_providers.dart';
import '../../../flashcards/presentation/screens/flashcard_study_screen.dart';
import '../../data/services/note_ai_service.dart';
import '../../domain/models/note_item.dart';
import '../../domain/note_document.dart';
import '../providers/note_library_providers.dart';
import '../providers/note_providers.dart';
import '../providers/note_tools_providers.dart';
import '../widgets/note_actions_menu.dart';
import '../widgets/note_ai_result_sheet.dart';
import '../widgets/note_detail_header.dart';
import '../widgets/note_reader/note_reader_view.dart';
import 'note_edit_screen.dart';

class NoteDetailScreen extends ConsumerStatefulWidget {
  const NoteDetailScreen({super.key, required this.noteId});

  final String noteId;

  @override
  ConsumerState<NoteDetailScreen> createState() => _NoteDetailScreenState();
}

class _NoteDetailScreenState extends ConsumerState<NoteDetailScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _busy = false;
  String? _parsedContent;
  NoteDocument? _document;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  NoteDocument _documentFor(String content) {
    if (_parsedContent != content || _document == null) {
      _parsedContent = content;
      _document = NoteDocument.parse(content);
    }
    return _document!;
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _guarded(Future<void> Function() task) async {
    setState(() => _busy = true);
    try {
      await task();
    } catch (error) {
      if (mounted) _showMessage(describeError(error, context.l10n));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _runAi(NoteItem note, NoteAiAction action) {
    return _guarded(() async {
      final result = await ref
          .read(noteAiServiceProvider)
          .run(action, note.content);
      if (!mounted) return;

      final choice = await NoteAiResultSheet.show(
        context,
        title: action.resultTitle,
        content: result,
      );
      if (choice != NoteAiResultChoice.append) return;

      final appended = '${note.content}\n\n## ${action.resultTitle}\n\n$result';
      await ref
          .read(noteRepositoryProvider)
          .updateNoteContent(note.id, appended);
      refreshNoteData(ref, note.courseId);
    });
  }

  Future<void> _createFlashcards(NoteItem note) {
    return _guarded(() async {
      final deck = await ref
          .read(flashcardDecksProvider.notifier)
          .generateFromNote(
            noteId: note.id,
            title: note.title,
            content: note.content,
          );
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => FlashcardStudyScreen(deckId: deck.id),
        ),
      );
    });
  }

  Future<void> _delete(NoteItem note) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Notu sil'),
        content: const Text('Bu not kalıcı olarak silinecek.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Vazgeç'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Sil'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    await _guarded(() async {
      await ref.read(noteRepositoryProvider).deleteNote(note.id);
      refreshNoteData(ref, note.courseId);
      if (mounted) Navigator.of(context).pop();
    });
  }

  Future<void> _onMenu(NoteItem note, NoteMenuAction action) async {
    switch (action) {
      case NoteMenuAction.summarize:
        await _runAi(note, NoteAiAction.summarize);
      case NoteMenuAction.simplify:
        await _runAi(note, NoteAiAction.simplify);
      case NoteMenuAction.quiz:
        await _runAi(note, NoteAiAction.quiz);
      case NoteMenuAction.flashcards:
        await _createFlashcards(note);
      case NoteMenuAction.shareText:
        await _guarded(
          () => ref.read(noteExportServiceProvider).shareText(note),
        );
      case NoteMenuAction.sharePdf:
        await _guarded(
          () => ref.read(noteExportServiceProvider).sharePdf(note),
        );
      case NoteMenuAction.edit:
        await Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => NoteEditScreen(note: note)));
      case NoteMenuAction.delete:
        await _delete(note);
    }
  }

  @override
  Widget build(BuildContext context) {
    final note = ref.watch(noteItemProvider(widget.noteId));
    if (note == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final pinned = ref.watch(notePinsProvider).contains(note.id);
    final courseId = note.courseId;
    final courseName = courseId == null
        ? null
        : ref.watch(coursesByIdProvider)[courseId]?.dersAdi;
    final accent = courseId == null
        ? Theme.of(context).colorScheme.primary
        : courseColorFor(courseId, context.appColors);
    final document = _documentFor(note.content);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Not'),
        bottom: _ReadingProgressBar(controller: _scrollController, busy: _busy),
        actions: [
          IconButton(
            icon: Icon(pinned ? Icons.push_pin : Icons.push_pin_outlined),
            onPressed: () =>
                ref.read(notePinsProvider.notifier).toggle(note.id),
          ),
          NoteActionsMenu(
            busy: _busy,
            onSelected: (action) => _onMenu(note, action),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: EdgeInsets.all(AppSpacing.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NoteDetailHeader(
                note: note,
                document: document,
                accent: accent,
                courseName: courseName,
              ),
              SizedBox(height: AppSpacing.lg),
              document.isEmpty
                  ? const _EmptyNoteMessage()
                  : NoteReaderView(document: document, accent: accent),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyNoteMessage extends StatelessWidget {
  const _EmptyNoteMessage();

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: appColors.border),
      ),
      child: Text(
        'Bu notun içeriği boş.',
        style: AppTextStyles.body(appColors.textSecondary),
      ),
    );
  }
}

class _ReadingProgressBar extends StatelessWidget
    implements PreferredSizeWidget {
  const _ReadingProgressBar({required this.controller, required this.busy});

  final ScrollController controller;
  final bool busy;

  @override
  Size get preferredSize => const Size.fromHeight(3);

  double _progress() {
    if (!controller.hasClients) return 0;
    final position = controller.position;
    if (!position.hasContentDimensions || position.maxScrollExtent <= 0) {
      return 0;
    }
    return (position.pixels / position.maxScrollExtent).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => LinearProgressIndicator(
        value: busy ? null : _progress(),
        minHeight: preferredSize.height,
        backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.08),
        color: theme.colorScheme.primary,
      ),
    );
  }
}
