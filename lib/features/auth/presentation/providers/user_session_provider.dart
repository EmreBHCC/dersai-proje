import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/providers/app_locale_provider.dart';
import '../../domain/auth_input_validator.dart';
import '../../domain/models/user_session.dart';

enum SignUpResult { signedIn, verificationRequired }

enum LogInResult { signedIn, verificationRequired }

class UserSessionNotifier extends Notifier<UserSession?> {
  static const String _deleteAccountFunction = 'delete_own_account';

  final _supabase = Supabase.instance.client;

  @override
  UserSession? build() => null;

  Future<SignUpResult> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final response = await _guard(
      () => _supabase.auth.signUp(
        email: email.trim(),
        password: password,
        data: {'full_name': fullName.trim()},
      ),
    );

    final identities = response.user?.identities;
    if (identities != null && identities.isEmpty) {
      throw const AuthException('Bu e-posta adresiyle zaten bir hesap var.');
    }

    final user = response.user;
    if (response.session == null || user == null) {
      return SignUpResult.verificationRequired;
    }
    _applyUser(user);
    return SignUpResult.signedIn;
  }

  Future<LogInResult> logIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );
      final user = response.user;
      if (user == null) {
        throw const AuthException('Giriş yapılamadı. Lütfen tekrar dene.');
      }
      _applyUser(user);
      return LogInResult.signedIn;
    } on AuthException catch (error) {
      if (error.code == 'email_not_confirmed') {
        await resendVerificationCode(email: email);
        return LogInResult.verificationRequired;
      }
      throw _localize(error);
    }
  }

  Future<void> verifySignupCode({
    required String email,
    required String token,
  }) async {
    final response = await _guard(
      () => _supabase.auth.verifyOTP(
        email: email.trim(),
        token: token,
        type: OtpType.signup,
      ),
    );
    final user = response.user;
    if (user == null) {
      throw const AuthException('Doğrulama başarısız oldu.');
    }
    _applyUser(user);
  }

  Future<void> resendVerificationCode({required String email}) async {
    await _guard(
      () => _supabase.auth.resend(type: OtpType.signup, email: email.trim()),
    );
  }

  void updateName(String fullName) {
    final current = state;
    final name = fullName.trim();
    if (current == null || name.isEmpty) return;
    state = current.copyWith(fullName: name);
  }

  Future<void> signOut() async {
    await _supabase.auth.signOut();
    state = null;
  }

  Future<void> deleteAccount() async {
    await _supabase.rpc<void>(_deleteAccountFunction);
    await _supabase.auth.signOut(scope: SignOutScope.local);
    state = null;
  }

  void _applyUser(User user) {
    final email = user.email ?? '';
    final metaName = user.userMetadata?['full_name'] as String?;
    final fullName = (metaName == null || metaName.trim().isEmpty)
        ? _nameFromEmail(email)
        : metaName.trim();
    state = UserSession(fullName: fullName, email: email);
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on AuthException catch (error) {
      throw _localize(error);
    }
  }

  AuthException _localize(AuthException error) {
    final l10n = ref.read(appLocalizationsProvider);
    final message = error.message.toLowerCase();
    final code = error.code;

    if (code == 'invalid_credentials' ||
        message.contains('invalid login credentials')) {
      return AuthException(l10n.authErrorInvalidCredentials);
    }
    if (code == 'user_already_exists' ||
        message.contains('already registered')) {
      return AuthException(l10n.authErrorUserExists);
    }
    if (code == 'weak_password' || message.contains('password should be')) {
      return AuthException(
        l10n.authErrorPasswordTooShort(AuthInputValidator.minPasswordLength),
      );
    }
    if (code == 'otp_expired' || message.contains('token has expired')) {
      return AuthException(l10n.authErrorCodeInvalid);
    }
    if (code == 'over_email_send_rate_limit' ||
        code == 'over_request_rate_limit' ||
        message.contains('rate limit')) {
      return AuthException(l10n.authErrorRateLimited);
    }
    return error;
  }

  String _nameFromEmail(String email) {
    final local = email.trim().split('@').first;
    final words = local
        .split(RegExp(r'[._\-+]+'))
        .where((word) => word.isNotEmpty)
        .map((word) => word[0].toUpperCase() + word.substring(1));
    final joined = words.join(' ');
    return joined.isEmpty
        ? ref.read(appLocalizationsProvider).studentFallbackName
        : joined;
  }
}

final userSessionProvider = NotifierProvider<UserSessionNotifier, UserSession?>(
  UserSessionNotifier.new,
);
