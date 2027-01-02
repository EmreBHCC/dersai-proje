import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/utils/error_messages.dart';
import '../../../../core/utils/turkish_date_formatter.dart';
import '../../../notes/domain/models/note_item.dart';
import '../../../notes/presentation/providers/note_library_providers.dart';

class NotePickerSheet extends ConsumerWidget {
  const NotePickerSheet({super.key});

  static Future<NoteItem?> show(BuildContext context) {
    return showModalBottomSheet<NoteItem>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const NotePickerSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final notesAsync = ref.watch(allNotesProvider);

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.screenPadding,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hangi nottan kart üretelim?',
                    style: AppTextStyles.sectionTitle(
                      theme.colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'Seçtiğin not yapay zeka ile bilgi kartlarına dönüşür.',
                    style: AppTextStyles.body(appColors.textSecondary),
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.md),
            Flexible(
              child: notesAsync.when(
                loading: () => Padding(
                  padding: EdgeInsets.all(AppSpacing.xl),
                  child: const Center(child: CircularProgressIndicator()),
                ),
                error: (error, _) => _SheetMessage(
                  message:
                      'Notlar yüklenemedi. ${describeError(error, context.l10n)}',
                ),
                data: (notes) => notes.isEmpty
                    ? const _SheetMessage(
                        message:
                            'Henüz notun yok. Önce Tara ya da Sesli Not ile '
                            'bir not oluştur.',
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        padding: EdgeInsets.fromLTRB(
                          AppSpacing.screenPadding,
                          0,
                          AppSpacing.screenPadding,
                          AppSpacing.md,
                        ),
                        itemCount: notes.length,
                        separatorBuilder: (_, _) =>
                            SizedBox(height: AppSpacing.sm),
                        itemBuilder: (context, index) =>
                            _NoteOption(note: notes[index]),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NoteOption extends StatelessWidget {
  const _NoteOption({required this.note});

  final NoteItem note;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return InkWell(
      onTap: () => Navigator.of(context).pop(note),
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Container(
        padding: EdgeInsets.all(AppSpacing.md - 2.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: appColors.border),
        ),
        child: Row(
          children: [
            Icon(
              Icons.description_outlined,
              size: 20.sp,
              color: theme.colorScheme.primary,
            ),
            SizedBox(width: AppSpacing.sm + 4.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    note.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.cardTitle(theme.colorScheme.onSurface),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    TurkishDateFormatter.relativeDay(
                      note.createdAt,
                      DateTime.now(),
                    ),
                    style: AppTextStyles.metadata(appColors.textSecondary),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 20.sp,
              color: appColors.textTertiary,
            ),
          ],
        ),
      ),
    );
  }
}

class _SheetMessage extends StatelessWidget {
  const _SheetMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screenPadding,
        0,
        AppSpacing.screenPadding,
        AppSpacing.lg,
      ),
      child: Text(
        message,
        style: AppTextStyles.body(context.appColors.textSecondary),
      ),
    );
  }
}
