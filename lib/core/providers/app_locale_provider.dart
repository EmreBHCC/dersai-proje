import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import '../utils/app_date_formatter.dart';

abstract final class AppLocales {
  static const Locale turkish = Locale('tr');
  static const Locale english = Locale('en');

  static const List<Locale> supported = [turkish, english];

  static Locale resolve(Locale? deviceLocale) {
    return deviceLocale?.languageCode == turkish.languageCode
        ? turkish
        : english;
  }
}

class AppLocaleNotifier extends Notifier<Locale> with WidgetsBindingObserver {
  @override
  Locale build() {
    final binding = WidgetsBinding.instance;
    binding.addObserver(this);
    ref.onDispose(() => binding.removeObserver(this));
    return AppLocales.resolve(binding.platformDispatcher.locale);
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    final preferred = locales == null || locales.isEmpty ? null : locales.first;
    state = AppLocales.resolve(preferred);
  }
}

final appLocaleProvider = NotifierProvider<AppLocaleNotifier, Locale>(
  AppLocaleNotifier.new,
);

final appLocalizationsProvider = Provider<AppLocalizations>((ref) {
  return lookupAppLocalizations(ref.watch(appLocaleProvider));
});

final appDateFormatterProvider = Provider<AppDateFormatter>((ref) {
  return AppDateFormatter(ref.watch(appLocalizationsProvider));
});
