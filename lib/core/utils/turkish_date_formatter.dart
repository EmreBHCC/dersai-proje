class TurkishDateFormatter {
  TurkishDateFormatter._();

  static const List<String> _months = [
    'Ocak',
    'Şubat',
    'Mart',
    'Nisan',
    'Mayıs',
    'Haziran',
    'Temmuz',
    'Ağustos',
    'Eylül',
    'Ekim',
    'Kasım',
    'Aralık',
  ];

  static const List<String> weekdays = [
    'Pazartesi',
    'Salı',
    'Çarşamba',
    'Perşembe',
    'Cuma',
    'Cumartesi',
    'Pazar',
  ];

  static const List<String> weekdaysShort = [
    'Pzt',
    'Sal',
    'Çar',
    'Per',
    'Cum',
    'Cmt',
    'Paz',
  ];

  static String weekdayName(DateTime date) => weekdays[date.weekday - 1];

  static String monthName(DateTime date) => _months[date.month - 1];

  static String weekdayShort(DateTime date) => weekdaysShort[date.weekday - 1];

  static String fullDate(DateTime date) =>
      '${date.day} ${monthName(date)} ${date.year}, ${weekdays[date.weekday - 1]}';

  static bool mentionsWeekday(String text, DateTime date) {
    final target = _fold(weekdayName(date));
    return text
        .split(RegExp(r'[^\p{L}]+', unicode: true))
        .any((word) => _fold(word) == target);
  }

  static String relativeDay(DateTime date, DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(date.year, date.month, date.day);
    final difference = today.difference(day).inDays;
    if (difference <= 0) return 'Bugün';
    if (difference == 1) return 'Dün';
    return '$difference gün önce';
  }

  static String _fold(String value) {
    return value
        .toLowerCase()
        .replaceAll('ı', 'i')
        .replaceAll('ş', 's')
        .replaceAll('ç', 'c')
        .replaceAll('ğ', 'g')
        .replaceAll('ö', 'o')
        .replaceAll('ü', 'u');
  }
}
