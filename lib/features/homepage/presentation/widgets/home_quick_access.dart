import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../app_tour/presentation/constants/app_tour_targets.dart';
import '../../../notes/presentation/screens/voice_note_screen.dart';
import '../../../scanner/presentation/screens/image_source_screen.dart';
import '../constants/home_tools.dart';
import 'create_note_tile.dart';
import 'home_tool_tile.dart';

class HomeQuickAccess extends StatelessWidget {
  const HomeQuickAccess({super.key});

  void _open(BuildContext context, WidgetBuilder builder) {
    Navigator.of(context).push(MaterialPageRoute(builder: builder));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: context.l10n.homeQuickAccess),
        SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(
              child: CreateNoteTile(
                key: AppTourTargets.scan,
                icon: Icons.document_scanner_rounded,
                title: context.l10n.homeScanTitle,
                subtitle: context.l10n.homeScanSubtitle,
                color: context.appColors.courseColors[0],
                highlighted: true,
                onTap: () => _open(context, (_) => const ImageSourceScreen()),
              ),
            ),
            SizedBox(width: AppSpacing.sm),
            Expanded(
              child: CreateNoteTile(
                key: AppTourTargets.voice,
                icon: Icons.mic_rounded,
                title: context.l10n.homeVoiceTitle,
                subtitle: context.l10n.homeVoiceSubtitle,
                color: context.appColors.courseColors[4],
                onTap: () => _open(context, (_) => const VoiceNoteScreen()),
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.sm),
        Row(
          key: AppTourTargets.studyTools,
          children: [
            for (final (index, tool) in HomeTools.all.indexed) ...[
              if (index > 0) SizedBox(width: AppSpacing.sm),
              Expanded(
                child: HomeToolTile(
                  tool: tool,
                  onTap: () => _open(context, tool.builder),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
