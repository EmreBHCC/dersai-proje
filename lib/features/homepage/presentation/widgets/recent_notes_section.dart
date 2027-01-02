import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/utils/error_messages.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../domain/models/recent_note.dart';
import 'recent_note_card.dart';

class RecentNotesSection extends StatelessWidget {
  const RecentNotesSection({super.key, required this.notes, this.onSeeAll});

  final AsyncValue<List<RecentNote>> notes;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
          child: SectionHeader(
            title: context.l10n.homeRecentNotes,
            actionLabel: onSeeAll == null ? null : context.l10n.commonSeeAll,
            onActionTap: onSeeAll,
          ),
        ),
        SizedBox(height: AppSpacing.md),
        notes.when(
          loading: () => const _RecentNotesSkeleton(),
          error: (error, _) => _RecentNotesMessage(
            message: context.l10n.homeNotesLoadError(
              describeError(error, context.l10n),
            ),
          ),
          data: (items) {
            if (items.isEmpty) {
              return _RecentNotesMessage(message: context.l10n.homeNoNotes);
            }
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.screenPadding,
              ),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (index, note) in items.indexed) ...[
                      if (index > 0) SizedBox(width: AppSpacing.sm),
                      RecentNoteCard(note: note),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _RecentNotesSkeleton extends StatelessWidget {
  const _RecentNotesSkeleton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 164.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
        itemCount: 3,
        separatorBuilder: (_, _) => SizedBox(width: AppSpacing.sm),
        itemBuilder: (_, _) => SkeletonBox(
          width: 176.w,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),
    );
  }
}

class _RecentNotesMessage extends StatelessWidget {
  const _RecentNotesMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: appColors.border),
        ),
        child: Text(
          message,
          style: AppTextStyles.body(appColors.textSecondary),
        ),
      ),
    );
  }
}
