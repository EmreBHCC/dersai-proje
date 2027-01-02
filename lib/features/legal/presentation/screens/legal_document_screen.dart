import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../domain/models/legal_document.dart';
import '../widgets/legal_section_view.dart';

class LegalDocumentScreen extends StatelessWidget {
  const LegalDocumentScreen({super.key, required this.document});

  final LegalDocument document;

  static Future<void> open(BuildContext context, LegalDocument document) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => LegalDocumentScreen(document: document),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Scaffold(
      appBar: AppBar(title: Text(document.title)),
      body: SafeArea(
        top: false,
        child: ListView.separated(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.screenPadding,
            AppSpacing.md,
            AppSpacing.screenPadding,
            AppSpacing.xl,
          ),
          itemCount: document.sections.length + 1,
          separatorBuilder: (_, _) => SizedBox(height: AppSpacing.lg),
          itemBuilder: (context, index) {
            if (index == 0) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Son güncelleme: ${document.lastUpdated}',
                    style: AppTextStyles.metadata(appColors.textTertiary),
                  ),
                  SizedBox(height: AppSpacing.sm + AppSpacing.xs),
                  Text(
                    document.introduction,
                    style: AppTextStyles.body(
                      appColors.textSecondary,
                    ).copyWith(height: 1.55),
                  ),
                ],
              );
            }
            return LegalSectionView(section: document.sections[index - 1]);
          },
        ),
      ),
    );
  }
}
