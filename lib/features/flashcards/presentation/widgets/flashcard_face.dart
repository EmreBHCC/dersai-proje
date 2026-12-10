import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/widgets/cover_art.dart';

class FlashcardFace extends StatelessWidget {
  const FlashcardFace({
    super.key,
    required this.text,
    required this.caption,
    required this.seed,
    required this.color,
    required this.showsAnswer,
  });

  final String text;
  final String caption;
  final String seed;
  final Color color;
  final bool showsAnswer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Container(
      key: ValueKey(showsAnswer),
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: appColors.border),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 56.h,
            width: double.infinity,
            child: CoverArt(
              seed: seed,
              color: showsAnswer ? appColors.success : color,
              title: showsAnswer ? 'C' : 'S',
              labelSize: 22,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppRadius.lg),
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(AppSpacing.lg),
                child: Text(
                  text,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.sectionTitle(
                    theme.colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.md),
            child: Text(
              caption,
              style: AppTextStyles.metadata(appColors.textTertiary),
            ),
          ),
        ],
      ),
    );
  }
}
