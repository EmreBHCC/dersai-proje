import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../app/theme/app_radius.dart';
import '../../../../../app/theme/app_spacing.dart';
import '../../../../../app/theme/app_text_styles.dart';
import '../../../../../app/theme/app_theme_extension.dart';

class VoiceTranscriptCard extends StatelessWidget {
  const VoiceTranscriptCard({
    super.key,
    required this.controller,
    required this.isListening,
    required this.onClear,
  });

  final TextEditingController controller;
  final bool isListening;
  final VoidCallback onClear;

  static int _wordCount(String text) {
    return text.split(RegExp(r'\s+')).where((word) => word.isNotEmpty).length;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;
    final borderColor = isListening
        ? theme.colorScheme.error.withValues(alpha: 0.5)
        : appColors.border;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.xs,
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: borderColor, width: isListening ? 1.5 : 1),
      ),
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final words = _wordCount(controller.text);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.notes_rounded,
                    size: 18.sp,
                    color: theme.colorScheme.primary,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    'Metin',
                    style: AppTextStyles.cardTitle(theme.colorScheme.onSurface),
                  ),
                  SizedBox(width: AppSpacing.sm),
                  Text(
                    '$words kelime',
                    style: AppTextStyles.metadata(appColors.textTertiary),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Temizle',
                    onPressed: words == 0 || isListening ? null : onClear,
                    icon: Icon(Icons.delete_outline_rounded, size: 20.sp),
                  ),
                ],
              ),
              TextField(
                controller: controller,
                readOnly: isListening,
                minLines: 5,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                textCapitalization: TextCapitalization.sentences,
                style: AppTextStyles.body(
                  theme.colorScheme.onSurface,
                ).copyWith(height: 1.55),
                decoration: InputDecoration(
                  isCollapsed: true,
                  border: InputBorder.none,
                  hintText:
                      'Söylediklerin burada yazıya dönüşecek. '
                      'Kayıt bittikten sonra metni düzeltebilirsin.',
                  hintStyle: AppTextStyles.body(appColors.textTertiary),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
