abstract final class AuthInputValidator {
  static const int minPasswordLength = 6;

  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? name(String value) {
    if (value.trim().isEmpty) return 'Adını ve soyadını gir.';
    return null;
  }

  static String? email(String value) {
    final email = value.trim();
    if (email.isEmpty) return 'E-posta adresini gir.';
    if (!_emailPattern.hasMatch(email)) {
      return 'Geçerli bir e-posta adresi gir.';
    }
    return null;
  }

  static String? password(String value) {
    if (value.isEmpty) return 'Şifreni gir.';
    if (value.length < minPasswordLength) {
      return 'Şifre en az $minPasswordLength karakter olmalı.';
    }
    return null;
  }

  static String? passwordConfirmation(String password, String confirmation) {
    if (confirmation != password) return 'Şifreler eşleşmiyor.';
    return null;
  }

  static String? firstError(List<String? Function()> checks) {
    for (final check in checks) {
      final error = check();
      if (error != null) return error;
    }
    return null;
  }
}
