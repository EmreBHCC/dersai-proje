class BadgeContext {
  const BadgeContext({
    required this.totalNotes,
    required this.scannedNotes,
    required this.voiceNotes,
    required this.courseCount,
    required this.examCount,
    required this.weekNotes,
    required this.weeklyGoal,
    required this.focusMinutes,
  });

  final int totalNotes;
  final int scannedNotes;
  final int voiceNotes;
  final int courseCount;
  final int examCount;
  final int weekNotes;
  final int weeklyGoal;
  final int focusMinutes;
}
