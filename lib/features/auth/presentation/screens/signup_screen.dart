import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/utils/error_messages.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/auth_input_validator.dart';
import '../providers/user_session_provider.dart';
import '../utils/auth_navigation.dart';
import '../widgets/auth_back_button.dart';
import '../widgets/auth_brand_header.dart';
import '../widgets/auth_footer_link.dart';
import '../widgets/auth_primary_button.dart';
import '../widgets/auth_screen_scaffold.dart';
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
      showAuthMessage(context, validationError);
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
      showAuthMessage(context, describeError(error));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return AuthScreenScaffold(
      children: [
        const AuthBackButton(),
        SizedBox(height: 6.h),
        const AuthBrandHeader(),
        SizedBox(height: 26.h),
        Text(
          'Hesap oluştur',
          style: TextStyle(
            fontSize: 22.sp,
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          'Akıllı çalışma asistanına katıl',
          style: TextStyle(fontSize: 14.5.sp, color: appColors.textSecondary),
        ),
        SizedBox(height: 24.h),
        AutofillGroup(
          child: Column(
            children: [
              AppTextField(
                label: 'Ad Soyad',
                controller: _nameController,
                hintText: 'Adını gir',
                icon: Icons.person_outline_rounded,
                keyboardType: TextInputType.name,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.name],
              ),
              SizedBox(height: 16.h),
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
                hintText:
                    'En az ${AuthInputValidator.minPasswordLength} karakter',
                icon: Icons.lock_outline_rounded,
                obscure: true,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.newPassword],
              ),
              SizedBox(height: 16.h),
              AppTextField(
                label: 'Şifre Tekrar',
                controller: _confirmController,
                hintText: 'Şifreni tekrar gir',
                icon: Icons.lock_outline_rounded,
                obscure: true,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.newPassword],
                onSubmitted: (_) => _signUp(),
              ),
            ],
          ),
        ),
        SizedBox(height: 10.h),
        Text.rich(
          TextSpan(
            text: 'Devam ederek ',
            style: TextStyle(fontSize: 12.5.sp, color: appColors.textTertiary),
            children: [
              TextSpan(
                text: 'Kullanım Şartları',
                style: TextStyle(color: theme.colorScheme.primary),
              ),
              const TextSpan(text: '\'nı kabul edersin.'),
            ],
          ),
        ),
        const Spacer(),
        SizedBox(height: 20.h),
        AuthPrimaryButton(
          label: _isLoading ? 'Hesap oluşturuluyor...' : 'Kayıt Ol',
          onPressed: _signUp,
        ),
        SizedBox(height: 22.h),
        AuthFooterLink(
          prompt: 'Zaten hesabın var mı? ',
          action: 'Giriş yap',
          onTap: () => Navigator.of(context).maybePop(),
        ),
      ],
    );
  }
}
