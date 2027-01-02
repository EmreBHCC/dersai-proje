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
import '../widgets/auth_back_button.dart';
import '../widgets/auth_brand_header.dart';
import '../widgets/auth_footer_link.dart';
import '../widgets/auth_legal_notice.dart';
import '../widgets/auth_primary_button.dart';
import '../widgets/auth_screen_scaffold.dart';
import '../widgets/auth_screen_title.dart';
import 'email_verification_screen.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    if (_isLoading) return;
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final validationError = AuthInputValidator.firstError([
      () => AuthInputValidator.name(name),
      () => AuthInputValidator.email(email),
      () => AuthInputValidator.password(password),
      () => AuthInputValidator.passwordConfirmation(
        password,
        _confirmController.text,
      ),
    ]);
    if (validationError != null) {
      showAuthMessage(context, validationError.message(context.l10n));
      return;
    }

    setState(() => _isLoading = true);
    try {
      final result = await ref
          .read(userSessionProvider.notifier)
          .signUp(fullName: name, email: email, password: password);

      if (!mounted) return;
      if (result == SignUpResult.signedIn) {
        openSignedInHome(context);
        return;
      }
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => EmailVerificationScreen(email: email),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      showAuthMessage(context, describeError(error, context.l10n));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AuthScreenScaffold(
      children: [
        const AuthBackButton(),
        SizedBox(height: 4.h),
        const AuthBrandHeader(),
        SizedBox(height: 24.h),
        AuthScreenTitle(
          title: l10n.authSignupTitle,
          subtitle: l10n.authSignupSubtitle,
        ),
        SizedBox(height: 28.h),
        AutofillGroup(
          child: Column(
            children: [
              AppTextField(
                label: l10n.authNameLabel,
                controller: _nameController,
                hintText: l10n.authNameHint,
                icon: Icons.person_outline_rounded,
                keyboardType: TextInputType.name,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.name],
              ),
              SizedBox(height: 18.h),
              AppTextField(
                label: l10n.authEmailLabel,
                controller: _emailController,
                hintText: l10n.authEmailHint,
                icon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
              ),
              SizedBox(height: 18.h),
              AppTextField(
                label: l10n.authPasswordLabel,
                controller: _passwordController,
                hintText: l10n.authSignupPasswordHint(
                  AuthInputValidator.minPasswordLength,
                ),
                icon: Icons.lock_outline_rounded,
                obscure: true,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.newPassword],
              ),
              SizedBox(height: 18.h),
              AppTextField(
                label: l10n.authPasswordConfirmLabel,
                controller: _confirmController,
                hintText: l10n.authPasswordConfirmHint,
                icon: Icons.lock_outline_rounded,
                obscure: true,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.newPassword],
                onSubmitted: (_) => _signUp(),
              ),
            ],
          ),
        ),
        SizedBox(height: 14.h),
        const AuthLegalNotice(),
        const Spacer(),
        SizedBox(height: 20.h),
        AuthPrimaryButton(
          label: _isLoading ? l10n.authSignupLoading : l10n.authSignupButton,
          onPressed: _signUp,
        ),
        SizedBox(height: 22.h),
        AuthFooterLink(
          prompt: l10n.authSignupHaveAccountPrompt,
          action: l10n.authSignupLoginAction,
          onTap: () => Navigator.of(context).maybePop(),
        ),
      ],
    );
  }
}
