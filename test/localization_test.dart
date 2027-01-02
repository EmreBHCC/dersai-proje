import 'package:dersai/core/providers/app_locale_provider.dart';
import 'package:dersai/core/utils/app_date_formatter.dart';
import 'package:dersai/features/auth/domain/auth_input_validator.dart';
import 'package:dersai/features/auth/presentation/utils/auth_input_error_message.dart';
import 'package:dersai/features/homepage/presentation/mappers/exam_countdown_mapper.dart';
import 'package:dersai/features/homepage/presentation/mappers/greeting_mapper.dart';
import 'package:dersai/features/profile/presentation/providers/profile_providers.dart';
import 'package:dersai/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final turkish = lookupAppLocalizations(AppLocales.turkish);
  final english = lookupAppLocalizations(AppLocales.english);

  group('AppLocales.resolve', () {
    test('uses turkish only for turkish devices', () {
      expect(AppLocales.resolve(const Locale('tr', 'TR')), AppLocales.turkish);
      expect(AppLocales.resolve(const Locale('en', 'US')), AppLocales.english);
      expect(AppLocales.resolve(const Locale('de')), AppLocales.english);
      expect(AppLocales.resolve(null), AppLocales.english);
    });
  });

  group('english strings', () {
    test('greeting and countdown follow the locale', () {
      expect(greetingFor(DateTime(2026, 1, 1, 9), english), 'Good morning');
      expect(countdownLabel(0, english), english.commonToday);
      expect(countdownLabel(1, turkish), 'Yarın');
      expect(countdownLabel(4, english), isNot(contains('gün')));
    });

    test('plural messages pick the right form', () {
      expect(english.homeTodaysCourses(0), isNot(english.homeTodaysCourses(1)));
      expect(turkish.homeTodaysCourses(2), 'Bugün 2 dersin var.');
    });

    test('validator errors are translated', () {
      final error = AuthInputValidator.email('');
      expect(error, isNotNull);
      expect(error!.message(turkish), isNot(error.message(english)));
    });

    test('dates are formatted in the selected language', () {
      final date = DateTime(2026, 3, 2, 14, 5);
      expect(AppDateFormatter(english).monthDay(date), 'March 2');
      expect(AppDateFormatter(turkish).monthDay(date), '2 Mart');
      expect(AppDateFormatter(english).time(date), '14:05');
    });

    test('weekly streak uses localized weekday labels', () {
      final streak = buildWeeklyStreak({}, english);
      expect(streak.days.first.label, english.profileWeekdayMon);
      expect(streak.statusLabel, english.profileStreakNotStarted);
    });
  });
}
