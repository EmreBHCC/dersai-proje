import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/utils/error_messages.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/auth_input_validator.dart';
import '../providers/user_session_provider.dart';
import '../utils/auth_input_error_message.dart';
import '../utils/auth_navigation.dart';
import '../widgets/auth_brand_header.dart';
import '../widgets/auth_footer_link.dart';
import '../widgets/auth_primary_button.dart';
import '../widgets/auth_screen_scaffold.dart';
import '../widgets/auth_screen_title.dart';
import 'email_verification_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _logIn() async {
    if (_isLoading) return;
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final validationError = AuthInputValidator.firstError([
      () => AuthInputValidator.email(email),
      () => AuthInputValidator.password(password),
    ]);
    if (validationError != null) {
      showAuthMessage(context, validationError.message(context.l10n));
      return;
    }

    setState(() => _isLoading = true);
    try {
      final result = await ref
          .read(userSessionProvider.notifier)
          .logIn(email: email, password: password);

      if (!mounted) return;
      if (result == LogInResult.verificationRequired) {
        showAuthMessage(context, context.l10n.authLoginVerificationRequired);
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => EmailVerificationScreen(email: email),
          ),
        );
        return;
      }
      openSignedInHome(context);
    } catch (error) {
      if (!mounted) return;
      showAuthMessage(context, describeError(error, context.l10n));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _goToSignup() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const SignupScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AuthScreenScaffold(
      children: [
        SizedBox(height: 36.h),
        const AuthBrandHeader(),
        SizedBox(height: 32.h),
        AuthScreenTitle(
          title: l10n.authLoginTitle,
          subtitle: l10n.authLoginSubtitle,
        ),
        SizedBox(height: 36.h),
        AutofillGroup(
          child: Column(
            children: [
              AppTextField(
                label: l10n.authEmailLabel,
                controller: _emailController,
                hintText: l10n.authEmailHint,
                icon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
              ),
              SizedBox(height: 20.h),
              AppTextField(
                label: l10n.authPasswordLabel,
                controller: _passwordController,
                hintText: l10n.authLoginPasswordHint,
                icon: Icons.lock_outline_rounded,
                obscure: true,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.password],
                onSubmitted: (_) => _logIn(),
              ),
            ],
          ),
        ),
        SizedBox(height: 32.h),
        AuthPrimaryButton(
          label: _isLoading ? l10n.authLoginLoading : l10n.authLoginButton,
          onPressed: _logIn,
        ),
        const Spacer(),
        SizedBox(height: 24.h),
        AuthFooterLink(
          prompt: l10n.authLoginNoAccountPrompt,
          action: l10n.authLoginSignUpAction,
          onTap: _goToSignup,
        ),
      ],
    );
  }
}
