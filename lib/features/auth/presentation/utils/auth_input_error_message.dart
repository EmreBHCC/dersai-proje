import '../../../../l10n/app_localizations.dart';
import '../../domain/auth_input_validator.dart';

extension AuthInputErrorMessage on AuthInputError {
  String message(AppLocalizations l10n) {
    return switch (this) {
      AuthInputError.nameMissing => l10n.authErrorNameMissing,
      AuthInputError.emailMissing => l10n.authErrorEmailMissing,
      AuthInputError.emailInvalid => l10n.authErrorEmailInvalid,
      AuthInputError.passwordMissing => l10n.authErrorPasswordMissing,
      AuthInputError.passwordTooShort => l10n.authErrorPasswordTooShort(
        AuthInputValidator.minPasswordLength,
      ),
      AuthInputError.passwordMismatch => l10n.authErrorPasswordMismatch,
    };
  }
}
