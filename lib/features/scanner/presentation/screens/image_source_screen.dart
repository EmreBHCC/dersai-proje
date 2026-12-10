import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../widgets/scan_hero_illustration.dart';
import '../widgets/scan_source_option_card.dart';
import '../widgets/scan_steps_row.dart';
import '../widgets/scan_tips_card.dart';
import 'scan_pages_screen.dart';

class ImageSourceScreen extends StatelessWidget {
  const ImageSourceScreen({super.key, this.courseId});

  final String? courseId;

  Future<void> _pick(BuildContext context, ImageSource source) async {
    final picker = ImagePicker();
    final List<XFile> picked;
    try {
      picked = source == ImageSource.camera
          ? [
              if (await picker.pickImage(source: source, maxWidth: 1920)
                  case final XFile photo)
                photo,
            ]
          : await picker.pickMultiImage(maxWidth: 1920);
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Fotoğrafa erişilemedi.')));
      return;
    }
    if (picked.isEmpty || !context.mounted) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ScanPagesScreen(
          courseId: courseId,
          initialPages: picked.map((file) => File(file.path)).toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sections = <Widget>[
      const ScanHeroIllustration(),
      const _ScanIntroText(),
      const ScanStepsRow(),
      ScanSourceOptionCard(
        primary: true,
        icon: Icons.photo_camera_rounded,
        title: 'Kameradan Çek',
        subtitle: 'Sayfayı hemen fotoğrafla',
        onTap: () => _pick(context, ImageSource.camera),
      ),
      ScanSourceOptionCard(
        icon: Icons.photo_library_rounded,
        title: 'Galeriden Seç',
        subtitle: 'Birden fazla sayfayı aynı anda seçebilirsin',
        onTap: () => _pick(context, ImageSource.gallery),
      ),
      const ScanTipsCard(),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Fotoğraf Tara')),
      body: SafeArea(
        child: ListView.separated(
          padding: EdgeInsets.all(AppSpacing.screenPadding),
          itemCount: sections.length,
          separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md + 4.h),
          itemBuilder: (context, index) => FadeSlideIn(
            delay: FadeSlideIn.staggered(index),
            child: sections[index],
          ),
        ),
      ),
    );
  }
}

class _ScanIntroText extends StatelessWidget {
  const _ScanIntroText();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Notunu dijitale çevir',
          style: AppTextStyles.sectionTitle(theme.colorScheme.onSurface),
        ),
        SizedBox(height: AppSpacing.xs),
        Text(
          'Defterinin ya da kitabının fotoğrafını ekle, yapay zeka onu '
          'konulara ayrılmış düzenli bir nota dönüştürsün.',
          style: AppTextStyles.body(context.appColors.textSecondary),
        ),
      ],
    );
  }
}
