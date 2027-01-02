import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/utils/error_messages.dart';
import '../../../../core/widgets/cover_art.dart';
import '../../domain/models/flashcard_deck.dart';
import '../providers/flashcard_providers.dart';
import '../widgets/note_picker_sheet.dart';
import 'flashcard_study_screen.dart';

class FlashcardDecksScreen extends ConsumerStatefulWidget {
  const FlashcardDecksScreen({super.key});

  @override
  ConsumerState<FlashcardDecksScreen> createState() =>
      _FlashcardDecksScreenState();
}

class _FlashcardDecksScreenState extends ConsumerState<FlashcardDecksScreen> {
  bool _generating = false;

  Future<void> _generateFromNote() async {
    final note = await NotePickerSheet.show(context);
    if (note == null || !mounted) return;

    setState(() => _generating = true);
    try {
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
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(describeError(error, context.l10n))),
      );
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final decks = ref.watch(flashcardDecksProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bilgi Kartları'),
        bottom: _generating
            ? PreferredSize(
                preferredSize: Size.fromHeight(3.h),
                child: LinearProgressIndicator(minHeight: 3.h),
              )
            : null,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _generating ? null : _generateFromNote,
        icon: const Icon(Icons.auto_awesome_rounded),
        label: Text(_generating ? 'Kartlar hazırlanıyor' : 'Nottan Oluştur'),
      ),
      body: SafeArea(
        child: decks.isEmpty
            ? const _EmptyDecks()
            : ListView.separated(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  AppSpacing.screenPadding,
                  AppSpacing.screenPadding,
                  96.h,
                ),
                itemCount: decks.length,
                separatorBuilder: (_, _) => SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, index) => _DeckTile(deck: decks[index]),
              ),
      ),
    );
  }
}

class _DeckTile extends ConsumerWidget {
  const _DeckTile({required this.deck});

  final FlashcardDeck deck;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => FlashcardStudyScreen(deckId: deck.id),
        ),
      ),
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: Container(
        padding: EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: appColors.border),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 64.w,
              height: 64.w,
              child: CoverArt(
                seed: deck.id,
                color: theme.colorScheme.primary,
                title: deck.title,
                labelSize: 20,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    deck.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.cardTitle(theme.colorScheme.onSurface),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    '${deck.cards.length} kart · ${deck.masteredCount} öğrenildi',
                    style: AppTextStyles.metadata(appColors.textSecondary),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded),
              color: appColors.textTertiary,
              onPressed: () =>
                  ref.read(flashcardDecksProvider.notifier).deleteDeck(deck.id),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyDecks extends StatelessWidget {
  const _EmptyDecks();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.screenPadding),
        child: Text(
          'Henüz bilgi kartın yok. "Nottan Oluştur" ile bir notunu yapay '
          'zeka yardımıyla bilgi kartlarına dönüştür.',
          textAlign: TextAlign.center,
          style: AppTextStyles.body(context.appColors.textSecondary),
        ),
      ),
    );
  }
}
