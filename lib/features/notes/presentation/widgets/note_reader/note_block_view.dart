import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../app/theme/app_radius.dart';
import '../../../../../app/theme/app_spacing.dart';
import '../../../../../app/theme/app_text_styles.dart';
import '../../../../../app/theme/app_theme_extension.dart';
import '../../../../../core/widgets/markdown_text.dart';
import '../../../domain/note_document.dart';

TextStyle _readingStyle(BuildContext context) {
  return AppTextStyles.body(
    Theme.of(context).colorScheme.onSurface,
  ).copyWith(height: 1.6);
}

class NoteBlockView extends StatelessWidget {
  const NoteBlockView({super.key, required this.block, required this.accent});

  final NoteBlock block;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return switch (block.type) {
      NoteBlockType.paragraph => InlineMarkdownText(
        block.lines.join('\n'),
        style: _readingStyle(context),
      ),
      NoteBlockType.bullets => _BulletList(lines: block.lines, accent: accent),
      NoteBlockType.numbered => _NumberedList(
        lines: block.lines,
        accent: accent,
      ),
      NoteBlockType.examples => _ExamplesCallout(
        lines: block.lines,
        accent: accent,
      ),
      NoteBlockType.quote => _QuoteBox(text: block.text),
    };
  }
}

class _BulletList extends StatelessWidget {
  const _BulletList({required this.lines, required this.accent});

  final List<String> lines;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final style = _readingStyle(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final line in lines)
          Padding(
            padding: EdgeInsets.only(bottom: 6.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 7.w,
                  height: 7.w,
                  margin: EdgeInsets.only(top: 9.h, right: 10.w),
                  decoration: BoxDecoration(
                    color: accent,
                    shape: BoxShape.circle,
                  ),
                ),
                Expanded(child: InlineMarkdownText(line, style: style)),
              ],
            ),
          ),
      ],
    );
  }
}

class _NumberedList extends StatelessWidget {
  const _NumberedList({required this.lines, required this.accent});

  final List<String> lines;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final style = _readingStyle(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < lines.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.sm),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 24.w,
                  height: 24.w,
                  margin: EdgeInsets.only(right: 10.w),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${i + 1}',
                    style: AppTextStyles.metadata(
                      accent,
                    ).copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                Expanded(child: InlineMarkdownText(lines[i], style: style)),
              ],
            ),
          ),
      ],
    );
  }
}

class _ExamplesCallout extends StatelessWidget {
  const _ExamplesCallout({required this.lines, required this.accent});

  final List<String> lines;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final style = _readingStyle(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.sm + 4.w),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border(
          left: BorderSide(color: accent, width: 3.w),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb_rounded, size: 18.sp, color: accent),
              SizedBox(width: 6.w),
              Text(
                lines.length == 1 ? 'Örnek' : 'Örnekler',
                style: AppTextStyles.buttonLabel(accent),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.sm),
          for (var i = 0; i < lines.length; i++) ...[
            if (i > 0)
              Divider(
                height: AppSpacing.md,
                color: accent.withValues(alpha: 0.2),
              ),
            InlineMarkdownText(lines[i], style: style),
          ],
        ],
      ),
    );
  }
}

class _QuoteBox extends StatelessWidget {
  const _QuoteBox({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.sm + 4.w),
      decoration: BoxDecoration(
        color: appColors.surfaceMuted,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.format_quote_rounded,
            size: 20.sp,
            color: appColors.textTertiary,
          ),
          SizedBox(width: AppSpacing.sm),
          Expanded(
            child: InlineMarkdownText(
              text,
              style: _readingStyle(
                context,
              ).copyWith(fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }
}
