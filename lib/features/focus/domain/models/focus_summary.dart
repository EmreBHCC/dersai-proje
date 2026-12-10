class FocusSummary {
  const FocusSummary({
    required this.todayMinutes,
    required this.weekMinutes,
    required this.totalMinutes,
  });

  factory FocusSummary.fromMinutesByDay(
    Map<String, int> minutesByDay,
    DateTime now,
  ) {
    final today = DateTime(now.year, now.month, now.day);
    final monday = today.subtract(Duration(days: today.weekday - 1));

    var todayMinutes = 0;
    var weekMinutes = 0;
    var totalMinutes = 0;

    for (final entry in minutesByDay.entries) {
      final date = DateTime.tryParse(entry.key);
      if (date == null) continue;
      totalMinutes += entry.value;
      if (!date.isBefore(monday)) weekMinutes += entry.value;
      if (date == today) todayMinutes += entry.value;
    }

    return FocusSummary(
      todayMinutes: todayMinutes,
      weekMinutes: weekMinutes,
      totalMinutes: totalMinutes,
    );
  }

  final int todayMinutes;
  final int weekMinutes;
  final int totalMinutes;
}
