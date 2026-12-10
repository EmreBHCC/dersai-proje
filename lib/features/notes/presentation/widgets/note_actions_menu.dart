import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';

enum NoteMenuAction {
  summarize(Icons.short_text_rounded, 'Özetle'),
  simplify(Icons.lightbulb_outline_rounded, 'Basitçe anlat'),
  quiz(Icons.quiz_outlined, 'Soru üret'),
  flashcards(Icons.style_outlined, 'Bilgi kartı oluştur'),
  shareText(Icons.ios_share_rounded, 'Metin olarak paylaş'),
  sharePdf(Icons.picture_as_pdf_outlined, 'PDF olarak paylaş'),
  edit(Icons.edit_outlined, 'Düzenle'),
  delete(Icons.delete_outline_rounded, 'Sil');

  const NoteMenuAction(this.icon, this.label);

  final IconData icon;
  final String label;

  bool get usesAi => aiActions.contains(this);

  static const List<NoteMenuAction> aiActions = [
    summarize,
    simplify,
    quiz,
    flashcards,
  ];

  static const List<NoteMenuAction> noteActions = [
    shareText,
    sharePdf,
    edit,
    delete,
  ];
}

class NoteActionsMenu extends StatelessWidget {
  const NoteActionsMenu({
    super.key,
    required this.busy,
    required this.onSelected,
  });

  final bool busy;
  final ValueChanged<NoteMenuAction> onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<NoteMenuAction>(
      tooltip: 'Not seçenekleri',
      icon: const Icon(Icons.more_vert_rounded),
      onSelected: onSelected,
      itemBuilder: (_) => [
        const _MenuHeader(label: 'YAPAY ZEKA İLE'),
        for (final action in NoteMenuAction.aiActions)
          _menuItem(action, enabled: !busy),
        const PopupMenuDivider(),
        for (final action in NoteMenuAction.noteActions)
          _menuItem(action, enabled: !busy),
      ],
    );
  }

  PopupMenuItem<NoteMenuAction> _menuItem(
    NoteMenuAction action, {
    required bool enabled,
  }) {
    return PopupMenuItem(
      value: action,
      enabled: enabled,
      child: _MenuRow(action: action),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.action});

  final NoteMenuAction action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = action == NoteMenuAction.delete
        ? theme.colorScheme.error
        : action.usesAi
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurface;

    return Row(
      children: [
        Icon(action.icon, size: 20.sp, color: color),
        SizedBox(width: AppSpacing.sm + 4.w),
        Flexible(
          child: Text(
            action.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.body(
              action == NoteMenuAction.delete
                  ? theme.colorScheme.error
                  : theme.colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}

class _MenuHeader extends PopupMenuEntry<NoteMenuAction> {
  const _MenuHeader({required this.label});

  final String label;

  @override
  double get height => 32.h;

  @override
  bool represents(NoteMenuAction? value) => false;

  @override
  State<_MenuHeader> createState() => _MenuHeaderState();
}

class _MenuHeaderState extends State<_MenuHeader> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.md,
        4.h,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          widget.label,
          style: AppTextStyles.metadata(
            context.appColors.textTertiary,
          ).copyWith(fontWeight: FontWeight.w700, letterSpacing: 0.6),
        ),
      ),
    );
  }
}
