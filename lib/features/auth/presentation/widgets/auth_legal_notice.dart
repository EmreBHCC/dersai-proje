import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../legal/data/legal_documents.dart';
import '../../../legal/presentation/screens/legal_document_screen.dart';

class AuthLegalNotice extends StatefulWidget {
  const AuthLegalNotice({super.key});

  @override
  State<AuthLegalNotice> createState() => _AuthLegalNoticeState();
}

class _AuthLegalNoticeState extends State<AuthLegalNotice> {
  late final TapGestureRecognizer _termsRecognizer = TapGestureRecognizer()
    ..onTap = () =>
        LegalDocumentScreen.open(context, LegalDocuments.termsOfUse);
  late final TapGestureRecognizer _privacyRecognizer = TapGestureRecognizer()
    ..onTap = () =>
        LegalDocumentScreen.open(context, LegalDocuments.privacyPolicy);

  @override
  void dispose() {
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final linkStyle = TextStyle(
      color: Theme.of(context).colorScheme.primary,
      fontWeight: FontWeight.w600,
    );

    return Text.rich(
      TextSpan(
        text: l10n.authLegalPrefix,
        style: TextStyle(
          fontSize: 12.5.sp,
          height: 1.45,
          color: context.appColors.textTertiary,
        ),
        children: [
          TextSpan(
            text: l10n.legalTermsOfUse,
            style: linkStyle,
            recognizer: _termsRecognizer,
          ),
          TextSpan(text: l10n.authLegalMiddle),
          TextSpan(
            text: l10n.legalPrivacyPolicy,
            style: linkStyle,
            recognizer: _privacyRecognizer,
          ),
          TextSpan(text: l10n.authLegalSuffix),
        ],
      ),
    );
  }
}
