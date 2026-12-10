import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../scanner/presentation/screens/image_source_screen.dart';
import '../../../scanner/presentation/widgets/scan_source_option_card.dart';
import '../screens/voice_note_screen.dart';

enum NoteSource { photo, voice }

class NoteSourceSheet extends StatelessWidget {
  const NoteSourceSheet({super.key, this.courseName});

  final String? courseName;

  static Future<void> show(
    BuildContext context, {
    required String courseId,
    String? courseName,
  }) async {
    final navigator = Navigator.of(context);
    final source = await showModalBottomSheet<NoteSource>(
      context: context,
      builder: (_) => NoteSourceSheet(courseName: courseName),
    );
    if (source == null) return;
    await navigator.push(
      MaterialPageRoute(
        builder: (_) => switch (source) {
          NoteSource.photo => ImageSourceScreen(courseId: courseId),
          NoteSource.voice => VoiceNoteScreen(courseId: courseId),
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.screenPadding,
          0,
          AppSpacing.screenPadding,
          AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notu nasıl eklemek istersin?',
              style: AppTextStyles.sectionTitle(theme.colorScheme.onSurface),
            ),
            if (courseName != null) ...[
              SizedBox(height: 4.h),
              Text(
                '$courseName dersine kaydedilecek.',
                style: AppTextStyles.body(appColors.textSecondary),
              ),
            ],
            SizedBox(height: AppSpacing.md),
            ScanSourceOptionCard(
              primary: true,
              icon: Icons.photo_camera_rounded,
              title: 'Fotoğraftan Not',
              subtitle: 'Sayfayı çek ya da galeriden seç',
              onTap: () => Navigator.of(context).pop(NoteSource.photo),
            ),
            SizedBox(height: AppSpacing.sm),
            ScanSourceOptionCard(
              icon: Icons.mic_rounded,
              title: 'Sesli Not',
              subtitle: 'Konuş, söylediklerin nota dönüşsün',
              onTap: () => Navigator.of(context).pop(NoteSource.voice),
            ),
          ],
        ),
      ),
    );
  }
}
