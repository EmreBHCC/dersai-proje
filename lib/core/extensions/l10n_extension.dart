import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';
import '../utils/app_date_formatter.dart';

extension AppLocalizationsContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  AppDateFormatter get dates => AppDateFormatter(l10n);
}
