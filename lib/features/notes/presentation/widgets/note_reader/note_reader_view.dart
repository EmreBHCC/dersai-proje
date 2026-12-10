import 'package:flutter/material.dart';

import '../../../../../app/theme/app_spacing.dart';
import '../../../../../core/widgets/fade_slide_in.dart';
import '../../../domain/note_document.dart';
import 'note_contents_chips.dart';
import 'note_key_points_card.dart';
import 'note_section_card.dart';
import 'note_summary_card.dart';

class NoteReaderView extends StatefulWidget {
  const NoteReaderView({
    super.key,
    required this.document,
    required this.accent,
  });

  final NoteDocument document;
  final Color accent;

  @override
  State<NoteReaderView> createState() => _NoteReaderViewState();
}

class _NoteReaderViewState extends State<NoteReaderView> {
  List<GlobalKey> _sectionKeys = const [];

  List<GlobalKey> _keysFor(int count) {
    if (_sectionKeys.length != count) {
      _sectionKeys = List.generate(count, (_) => GlobalKey());
    }
    return _sectionKeys;
  }

  void _jumpTo(int index) {
    final targetContext = _sectionKeys[index].currentContext;
    if (targetContext == null) return;
    Scrollable.ensureVisible(
      targetContext,
      alignment: 0.04,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final document = widget.document;
    final sections = document.sections;
    final keys = _keysFor(sections.length);
    final gap = SizedBox(height: AppSpacing.sm + AppSpacing.xs);
    var sectionNumber = 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (document.intro.isNotEmpty) ...[
          FadeSlideIn(
            child: NoteSummaryCard(
              blocks: document.intro,
              accent: widget.accent,
              highlighted: sections.isNotEmpty,
            ),
          ),
          gap,
        ],
        if (sections.length > 1) ...[
          NoteContentsChips(
            headings: [for (final section in sections) section.heading],
            accent: widget.accent,
            onSelected: _jumpTo,
          ),
          gap,
        ],
        for (var i = 0; i < sections.length; i++)
          Padding(
            key: keys[i],
            padding: EdgeInsets.only(bottom: AppSpacing.sm + AppSpacing.xs),
            child: FadeSlideIn(
              delay: FadeSlideIn.staggered(i + 1),
              child: sections[i].isKeyPoints
                  ? NoteKeyPointsCard(section: sections[i])
                  : NoteSectionCard(
                      number: ++sectionNumber,
                      section: sections[i],
                      accent: widget.accent,
                    ),
            ),
          ),
      ],
    );
  }
}
