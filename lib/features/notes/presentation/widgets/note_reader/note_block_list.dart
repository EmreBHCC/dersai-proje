import 'package:flutter/material.dart';

import '../../../../../app/theme/app_spacing.dart';
import '../../../domain/note_document.dart';
import 'note_block_view.dart';

class NoteBlockList extends StatelessWidget {
  const NoteBlockList({super.key, required this.blocks, required this.accent});

  final List<NoteBlock> blocks;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < blocks.length; i++) ...[
          if (i > 0) SizedBox(height: AppSpacing.sm + AppSpacing.xs),
          NoteBlockView(block: blocks[i], accent: accent),
        ],
      ],
    );
  }
}
