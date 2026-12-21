import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/utils/error_messages.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/auth_input_validator.dart';
import '../providers/user_session_provider.dart';
import '../utils/auth_navigation.dart';
import '../widgets/auth_brand_header.dart';
import '../widgets/auth_footer_link.dart';
import '../widgets/auth_primary_button.dart';
import '../widgets/auth_screen_scaffold.dart';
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
      showAuthMessage(context, validationError);
      return;
    }

    setState(() => _isLoading = true);
    try {
      final result = await ref
          .read(userSessionProvider.notifier)
          .logIn(email: email, password: password);

      if (!mounted) return;
      if (result == LogInResult.verificationRequired) {
        showAuthMessage(
          context,
          'Hesabını doğrulaman gerekiyor. E-postana yeni bir kod gönderdik.',
        );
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
      showAuthMessage(context, describeError(error));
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
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return AuthScreenScaffold(
      children: [
        SizedBox(height: 8.h),
        const AuthBrandHeader(),
        SizedBox(height: 28.h),
        Text(
          'Tekrar hoş geldin',
          style: TextStyle(
            fontSize: 22.sp,
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          'Devam etmek için giriş yap',
          style: TextStyle(fontSize: 14.5.sp, color: appColors.textSecondary),
        ),
        SizedBox(height: 24.h),
        AutofillGroup(
          child: Column(
            children: [
              AppTextField(
                label: 'E-posta',
                controller: _emailController,
                hintText: 'ornek@mail.com',
                icon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
              ),
              SizedBox(height: 16.h),
              AppTextField(
                label: 'Şifre',
                controller: _passwordController,
                hintText: 'Şifreni gir',
                icon: Icons.lock_outline_rounded,
                obscure: true,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.password],
                onSubmitted: (_) => _logIn(),
              ),
            ],
          ),
        ),
        const Spacer(),
        SizedBox(height: 20.h),
        AuthPrimaryButton(
          label: _isLoading ? 'Giriş yapılıyor...' : 'Giriş Yap',
          onPressed: _logIn,
        ),
        SizedBox(height: 22.h),
        AuthFooterLink(
          prompt: 'Hesabın yok mu? ',
          action: 'Kayıt ol',
          onTap: _goToSignup,
        ),
      ],
    );
  }
}
