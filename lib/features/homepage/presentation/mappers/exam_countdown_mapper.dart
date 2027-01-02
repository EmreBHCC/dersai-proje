import '../../../../core/utils/app_date_formatter.dart';
import '../../../../l10n/app_localizations.dart';

int daysUntil(DateTime date, DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  final target = DateTime(date.year, date.month, date.day);
  return target.difference(today).inDays;
}

String countdownLabel(int days, AppLocalizations l10n) {
  if (days <= 0) return l10n.commonToday;
  if (days == 1) return l10n.commonTomorrow;
  return l10n.commonDayCount(days);
}

String examScheduleLabel(DateTime date, AppDateFormatter dates) {
  return '${dates.monthDay(date)} · ${dates.weekdayName(date)} · '
      '${dates.time(date)}';
}
