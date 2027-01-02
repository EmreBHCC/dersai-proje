import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/utils/error_messages.dart';
import '../providers/user_session_provider.dart';
import '../utils/auth_navigation.dart';
import '../widgets/auth_back_button.dart';
import '../widgets/auth_icon_badge.dart';
import '../widgets/auth_primary_button.dart';
import '../widgets/auth_screen_scaffold.dart';
import '../widgets/otp_code_input.dart';
import '../widgets/resend_code_link.dart';

class EmailVerificationScreen extends ConsumerStatefulWidget {
  const EmailVerificationScreen({super.key, required this.email});

  final String email;

  @override
  ConsumerState<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState
    extends ConsumerState<EmailVerificationScreen> {
  String _code = '';
  bool _isVerifying = false;

  Future<void> _verify() async {
    if (_isVerifying || _code.length != 6) return;

    setState(() => _isVerifying = true);
    try {
      await ref
          .read(userSessionProvider.notifier)
          .verifySignupCode(email: widget.email, token: _code);

      if (!mounted) return;
      openSignedInHome(context);
    } catch (error) {
      if (!mounted) return;
      showAuthMessage(context, describeError(error, context.l10n));
    } finally {
      if (mounted) setState(() => _isVerifying = false);
    }
  }

  Future<bool> _resend() async {
    try {
      await ref
          .read(userSessionProvider.notifier)
          .resendVerificationCode(email: widget.email);
      return true;
    } catch (error) {
      if (mounted) showAuthMessage(context, describeError(error, context.l10n));
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return AuthScreenScaffold(
      children: [
        const AuthBackButton(),
        SizedBox(height: 28.h),
        const Center(
          child: AuthIconBadge(icon: Icons.mark_email_read_outlined),
        ),
        SizedBox(height: 20.h),
        Text(
          context.l10n.authVerifyTitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          context.l10n.authVerifySentTo,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14.5.sp, color: appColors.textSecondary),
        ),
        SizedBox(height: 2.h),
        Text(
          widget.email,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14.5.sp,
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 26.h),
        OtpCodeInput(onChanged: (value) => setState(() => _code = value)),
        SizedBox(height: 20.h),
        ResendCodeLink(onResend: _resend),
        const Spacer(),
        SizedBox(height: 20.h),
        AuthPrimaryButton(
          label: _isVerifying
              ? context.l10n.authVerifyLoading
              : context.l10n.authVerifyButton,
          onPressed: _verify,
        ),
      ],
    );
  }
}
