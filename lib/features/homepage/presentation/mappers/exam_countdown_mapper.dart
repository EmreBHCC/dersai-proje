import '../../../../core/utils/turkish_date_formatter.dart';

int daysUntil(DateTime date, DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  final target = DateTime(date.year, date.month, date.day);
  return target.difference(today).inDays;
}

String countdownLabel(int days) {
  if (days <= 0) return 'Bugün';
  if (days == 1) return 'Yarın';
  return '$days gün';
}

String examScheduleLabel(DateTime date) {
  final hour = date.hour.toString().padLeft(2, '0');
  final minute = date.minute.toString().padLeft(2, '0');
  return '${date.day} ${TurkishDateFormatter.monthName(date)} · '
      '${TurkishDateFormatter.weekdayName(date)} · $hour:$minute';
}
