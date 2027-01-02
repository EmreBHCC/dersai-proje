import 'package:intl/intl.dart';

import '../../l10n/app_localizations.dart';

class AppDateFormatter {
  AppDateFormatter(this._l10n)
    : _monthDay = DateFormat.MMMMd(_l10n.localeName),
      _weekday = DateFormat.EEEE(_l10n.localeName),
      _weekdayShort = DateFormat.E(_l10n.localeName),
      _fullDate = DateFormat.yMMMMd(_l10n.localeName),
      _time = DateFormat.Hm(_l10n.localeName);

  final AppLocalizations _l10n;
  final DateFormat _monthDay;
  final DateFormat _weekday;
  final DateFormat _weekdayShort;
  final DateFormat _fullDate;
  final DateFormat _time;

  String monthDay(DateTime date) => _monthDay.format(date);

  String weekdayName(DateTime date) => _weekday.format(date);

  String weekdayShort(DateTime date) => _weekdayShort.format(date);

  String time(DateTime date) => _time.format(date);

  String fullDate(DateTime date) =>
      '${_fullDate.format(date)}, ${_weekday.format(date)}';

  String relativeDay(DateTime date, DateTime now) {
    final difference = _daysBetween(date, now);
    if (difference <= 0) return _l10n.commonToday;
    if (difference == 1) return _l10n.commonYesterday;
    return _l10n.commonDaysAgo(difference);
  }

  String relativeDayWithTime(DateTime date, DateTime now) {
    final day = relativeDay(date, now);
    if (_daysBetween(date, now) > 1) return day;
    return _l10n.commonDayAndTime(day, time(date));
  }

  static int _daysBetween(DateTime date, DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(date.year, date.month, date.day);
    return today.difference(day).inDays;
  }
}
