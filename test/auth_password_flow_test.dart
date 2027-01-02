import 'package:dersai/app/theme/app_theme.dart';
import 'package:dersai/features/auth/domain/auth_input_validator.dart';
import 'package:dersai/features/auth/presentation/screens/email_verification_screen.dart';
import 'package:dersai/features/auth/presentation/screens/login_screen.dart';
import 'package:dersai/features/auth/presentation/screens/signup_screen.dart';
import 'package:dersai/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (_, _) => MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,

          theme: brightness == Brightness.light
              ? AppTheme.light(Colors.blue)
              : AppTheme.dark(Colors.blue),
          home: screen,
        ),
      ),
    ),
  );
  await _settle(tester);
}

Future<void> _tapButton(WidgetTester tester, String label) async {
  await tester.ensureVisible(find.text(label));
  await tester.tap(find.text(label));
  await _settle(tester);
}

void main() {
  group('AuthInputValidator', () {
    test('rejects malformed emails', () {
      expect(AuthInputValidator.email(''), isNotNull);
      expect(AuthInputValidator.email('ogrenci'), isNotNull);
      expect(AuthInputValidator.email('ogrenci@ornek'), isNotNull);
      expect(AuthInputValidator.email(' ogrenci@ornek.com '), isNull);
    });

    test('enforces minimum password length and confirmation', () {
      expect(AuthInputValidator.password('12345'), isNotNull);
      expect(AuthInputValidator.password('123456'), isNull);
      expect(
        AuthInputValidator.passwordConfirmation('123456', '123457'),
        AuthInputError.passwordMismatch,
      );
      expect(
        AuthInputValidator.passwordConfirmation('123456', '123456'),
        isNull,
      );
    });

    test('returns the first failing check', () {
      final error = AuthInputValidator.firstError([
        () => null,
        () => AuthInputError.emailInvalid,
        () => AuthInputError.passwordTooShort,
      ]);
      expect(error, AuthInputError.emailInvalid);
    });
  });

  for (final brightness in Brightness.values) {
    testWidgets('auth screens render in ${brightness.name}', (tester) async {
      for (final screen in const <Widget>[
        LoginScreen(),
        SignupScreen(),
        EmailVerificationScreen(email: 'ogrenci@ornek.com'),
      ]) {
        await _pump(tester, screen, brightness: brightness);
        expect(tester.takeException(), isNull);
      }
    });
  }

  testWidgets('login asks for a password', (tester) async {
    await _pump(tester, const LoginScreen());

    expect(find.text('Şifre'), findsOneWidget);
    expect(find.text('Şifremi unuttum'), findsNothing);

    await tester.enterText(find.byType(TextField).first, 'ogrenci@ornek.com');
    await _tapButton(tester, 'Giriş Yap');
    expect(find.text('Şifreni gir.'), findsOneWidget);
  });

  testWidgets('signup requires matching passwords', (tester) async {
    await _pump(tester, const SignupScreen());

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Deniz Yılmaz');
    await tester.enterText(fields.at(1), 'ogrenci@ornek.com');
    await tester.enterText(fields.at(2), '123456');
    await tester.enterText(fields.at(3), '654321');
    await _tapButton(tester, 'Kayıt Ol');

    expect(find.text('Şifreler eşleşmiyor.'), findsOneWidget);
  });
}
