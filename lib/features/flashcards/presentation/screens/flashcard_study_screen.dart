import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../domain/models/flashcard.dart';
import '../providers/flashcard_providers.dart';
import '../widgets/flashcard_face.dart';

class FlashcardStudyScreen extends ConsumerStatefulWidget {
  const FlashcardStudyScreen({super.key, required this.deckId});

  final String deckId;

  @override
  ConsumerState<FlashcardStudyScreen> createState() =>
      _FlashcardStudyScreenState();
}

class _FlashcardStudyScreenState extends ConsumerState<FlashcardStudyScreen> {
  late List<String> _queue = _buildQueue();
  int _index = 0;
  int _knownCount = 0;
  bool _showsAnswer = false;

  List<String> _buildQueue() {
    final deck = ref.read(flashcardDeckProvider(widget.deckId));
    if (deck == null) return const [];
    final cards = [...deck.cards]..sort((a, b) => a.box.compareTo(b.box));
    return cards.map((card) => card.id).toList();
  }

  Future<void> _rate(bool known) async {
    await ref
        .read(flashcardDecksProvider.notifier)
        .rateCard(deckId: widget.deckId, cardId: _queue[_index], known: known);
    setState(() {
      if (known) _knownCount++;
      _index++;
      _showsAnswer = false;
    });
  }

  void _restart() {
    setState(() {
      _queue = _buildQueue();
      _index = 0;
      _knownCount = 0;
      _showsAnswer = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final deck = ref.watch(flashcardDeckProvider(widget.deckId));

    return Scaffold(
      appBar: AppBar(title: Text(deck?.title ?? 'Bilgi Kartları')),
      body: SafeArea(
        child: deck == null || _queue.isEmpty
            ? const _StudyMessage(message: 'Bu destede kart bulunamadı.')
            : _index >= _queue.length
            ? _StudySummary(
                known: _knownCount,
                total: _queue.length,
                onRestart: _restart,
              )
            : _buildStudy(deck.cards),
      ),
    );
  }

  Widget _buildStudy(List<Flashcard> cards) {
    final appColors = context.appColors;
    final card = cards.firstWhere(
      (candidate) => candidate.id == _queue[_index],
    );

    return Padding(
      padding: EdgeInsets.all(AppSpacing.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _StudyProgress(current: _index, total: _queue.length),
          SizedBox(height: AppSpacing.md),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _showsAnswer = !_showsAnswer),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, animation) => ScaleTransition(
                  scale: Tween<double>(begin: 0.95, end: 1).animate(animation),
                  child: FadeTransition(opacity: animation, child: child),
                ),
                child: FlashcardFace(
                  text: _showsAnswer ? card.back : card.front,
                  caption: _showsAnswer
                      ? 'Cevap'
                      : 'Cevabı görmek için karta dokun',
                  seed: card.id,
                  color: Theme.of(context).colorScheme.primary,
                  showsAnswer: _showsAnswer,
                ),
              ),
            ),
          ),
          SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: _RatingButton(
                  label: 'Tekrar',
                  color: appColors.warning,
                  onTap: _showsAnswer ? () => _rate(false) : null,
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _RatingButton(
                  label: 'Biliyorum',
                  color: appColors.success,
                  onTap: _showsAnswer ? () => _rate(true) : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StudyProgress extends StatelessWidget {
  const _StudyProgress({required this.current, required this.total});

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Kart ${current + 1} / $total',
          style: AppTextStyles.metadata(appColors.textSecondary),
        ),
        SizedBox(height: 6.h),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: LinearProgressIndicator(
            value: current / total,
            minHeight: 6.h,
            backgroundColor: appColors.surfaceMuted,
          ),
        ),
      ],
    );
  }
}

class _RatingButton extends StatelessWidget {
  const _RatingButton({
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52.h,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          disabledBackgroundColor: color.withValues(alpha: 0.25),
          disabledForegroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
        ),
        child: Text(label, style: AppTextStyles.buttonLabel(Colors.white)),
      ),
    );
  }
}

class _StudySummary extends StatelessWidget {
  const _StudySummary({
    required this.known,
    required this.total,
    required this.onRestart,
  });

  final int known;
  final int total;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$known / $total',
              style: AppTextStyles.greeting(theme.colorScheme.primary),
            ),
            SizedBox(height: AppSpacing.sm),
            Text(
              'kartı bildin',
              style: AppTextStyles.body(appColors.textSecondary),
            ),
            SizedBox(height: AppSpacing.lg),
            ElevatedButton(
              onPressed: onRestart,
              child: const Text('Tekrar Çalış'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StudyMessage extends StatelessWidget {
  const _StudyMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        message,
        style: AppTextStyles.body(context.appColors.textSecondary),
      ),
    );
  }
}
