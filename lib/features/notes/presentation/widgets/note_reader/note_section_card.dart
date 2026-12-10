import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../app/theme/app_radius.dart';
import '../../../../../app/theme/app_spacing.dart';
import '../../../../../app/theme/app_text_styles.dart';
import '../../../../../app/theme/app_theme_extension.dart';
import '../../../domain/note_document.dart';
import 'note_block_list.dart';

class NoteSectionCard extends StatefulWidget {
  const NoteSectionCard({
    super.key,
    required this.number,
    required this.section,
    required this.accent,
  });

  final int number;
  final NoteSection section;
  final Color accent;

  @override
  State<NoteSectionCard> createState() => _NoteSectionCardState();
}

class _NoteSectionCardState extends State<NoteSectionCard> {
  bool _expanded = true;

  void _toggle() {
    HapticFeedback.selectionClick();
    setState(() => _expanded = !_expanded);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    const duration = Duration(milliseconds: 240);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColors.border),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: _toggle,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  _SectionNumber(number: widget.number, color: widget.accent),
                  SizedBox(width: AppSpacing.sm + 4.w),
                  Expanded(
                    child: Text(
                      widget.section.heading,
                      style: AppTextStyles.cardTitle(
                        theme.colorScheme.onSurface,
                      ).copyWith(fontSize: 17.sp),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _expanded ? 0.5 : 0,
                    duration: duration,
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 24.sp,
                      color: appColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: duration,
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: _expanded && widget.section.blocks.isNotEmpty
                ? Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      0,
                      AppSpacing.md,
                      AppSpacing.md,
                    ),
                    child: NoteBlockList(
                      blocks: widget.section.blocks,
                      accent: widget.accent,
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

class _SectionNumber extends StatelessWidget {
  const _SectionNumber({required this.number, required this.color});

  final int number;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32.w,
      height: 32.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Text(
        '$number',
        style: AppTextStyles.buttonLabel(
          Theme.of(context).colorScheme.onPrimary,
        ),
      ),
    );
  }
}
