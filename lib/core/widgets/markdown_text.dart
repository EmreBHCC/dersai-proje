import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../app/theme/app_spacing.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/theme/app_theme_extension.dart';

class MarkdownText extends StatelessWidget {
  const MarkdownText(this.data, {super.key});

  final String data;

  @override
  Widget build(BuildContext context) {
    final lines = data.split('\n');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [for (final line in lines) _MarkdownLine(line: line)],
    );
  }
}

class _MarkdownLine extends StatelessWidget {
  const _MarkdownLine({required this.line});

  final String line;

  static final RegExp _heading = RegExp(r'^(#{1,3})\s+(.*)$');
  static final RegExp _bullet = RegExp(r'^\s*[-*•]\s+(.*)$');
  static final RegExp _numbered = RegExp(r'^\s*(\d+)[.)]\s+(.*)$');

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final trimmed = line.trim();

    if (trimmed.isEmpty) return SizedBox(height: AppSpacing.sm);

    final heading = _heading.firstMatch(trimmed);
    if (heading != null) {
      final level = heading.group(1)!.length;
      final style = level == 1
          ? AppTextStyles.sectionTitle(theme.colorScheme.onSurface)
          : AppTextStyles.cardTitle(theme.colorScheme.onSurface);
      return Padding(
        padding: EdgeInsets.only(
          top: level == 1 ? 0 : AppSpacing.sm,
          bottom: 4.h,
        ),
        child: InlineMarkdownText(heading.group(2)!, style: style),
      );
    }

    final bullet = _bullet.firstMatch(trimmed);
    if (bullet != null) {
      return _ListLine(marker: '•', text: bullet.group(1)!);
    }

    final numbered = _numbered.firstMatch(trimmed);
    if (numbered != null) {
      return _ListLine(
        marker: '${numbered.group(1)}.',
        text: numbered.group(2)!,
      );
    }

    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: InlineMarkdownText(
        trimmed,
        style: AppTextStyles.body(
          appColors.textSecondary,
        ).copyWith(height: 1.5),
      ),
    );
  }
}

class _ListLine extends StatelessWidget {
  const _ListLine({required this.marker, required this.text});

  final String marker;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.only(left: AppSpacing.sm, bottom: 4.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 22.w,
            child: Text(
              marker,
              style: AppTextStyles.body(theme.colorScheme.primary),
            ),
          ),
          Expanded(
            child: InlineMarkdownText(
              text,
              style: AppTextStyles.body(
                appColors.textSecondary,
              ).copyWith(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class InlineMarkdownText extends StatelessWidget {
  const InlineMarkdownText(this.text, {super.key, required this.style});

  final String text;
  final TextStyle style;

  static final RegExp _bold = RegExp(r'\*\*(.+?)\*\*');

  @override
  Widget build(BuildContext context) {
    final spans = <TextSpan>[];
    var cursor = 0;
    for (final match in _bold.allMatches(text)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, match.start)));
      }
      spans.add(
        TextSpan(
          text: match.group(1),
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      );
      cursor = match.end;
    }
    if (cursor < text.length) spans.add(TextSpan(text: text.substring(cursor)));

    return Text.rich(TextSpan(style: style, children: spans));
  }
}
