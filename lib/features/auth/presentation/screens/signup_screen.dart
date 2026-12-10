import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_theme_extension.dart';
import '../providers/user_session_provider.dart';
import '../widgets/auth_back_button.dart';
import '../widgets/auth_brand_header.dart';
import '../widgets/auth_primary_button.dart';
import '../widgets/auth_screen_scaffold.dart';
import '../../../../core/widgets/app_text_field.dart';
import 'email_verification_screen.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _goToVerification() async {
    final email = _emailController.text.trim();

    setState(() => _isLoading = true);
    try {
      await ref
          .read(userSessionProvider.notifier)
          .signUp(fullName: _nameController.text, email: email);

      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => EmailVerificationScreen(email: email),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      final message = e.toString().replaceFirst('Exception: ', '');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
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
        AppTextField(
          label: 'Ad Soyad',
          controller: _nameController,
          hintText: 'Adını gir',
          icon: Icons.person_outline_rounded,
          keyboardType: TextInputType.name,
          autofillHints: const [AutofillHints.name],
        ),
        SizedBox(height: 16.h),
        AppTextField(
          label: 'E-posta',
          controller: _emailController,
          hintText: 'ornek@mail.com',
          icon: Icons.mail_outline_rounded,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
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
          label: _isLoading ? 'Gönderiliyor...' : 'Doğrulama Kodu Gönder',
          onPressed: _isLoading
              ? () {}
              : () {
                  _goToVerification();
                },
        ),
        SizedBox(height: 22.h),
        Center(
          child: GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            behavior: HitTestBehavior.opaque,
            child: Text.rich(
              TextSpan(
                text: 'Zaten hesabın var mı? ',
                style: TextStyle(
                  fontSize: 13.5.sp,
                  color: appColors.textSecondary,
                ),
                children: [
                  TextSpan(
                    text: 'Giriş yap',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
