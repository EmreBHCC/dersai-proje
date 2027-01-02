enum AuthInputError {
  nameMissing,
  emailMissing,
  emailInvalid,
  passwordMissing,
  passwordTooShort,
  passwordMismatch,
}

abstract final class AuthInputValidator {
  static const int minPasswordLength = 6;

  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static AuthInputError? name(String value) {
    if (value.trim().isEmpty) return AuthInputError.nameMissing;
    return null;
  }

  static AuthInputError? email(String value) {
    final email = value.trim();
    if (email.isEmpty) return AuthInputError.emailMissing;
    if (!_emailPattern.hasMatch(email)) return AuthInputError.emailInvalid;
    return null;
  }

  static AuthInputError? password(String value) {
    if (value.isEmpty) return AuthInputError.passwordMissing;
    if (value.length < minPasswordLength) {
      return AuthInputError.passwordTooShort;
    }
    return null;
  }

  static AuthInputError? passwordConfirmation(
    String password,
    String confirmation,
  ) {
    if (confirmation != password) return AuthInputError.passwordMismatch;
    return null;
  }

  static AuthInputError? firstError(List<AuthInputError? Function()> checks) {
    for (final check in checks) {
      final error = check();
      if (error != null) return error;
    }
    return null;
  }
}
