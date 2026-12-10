class WeeklyGoalProgress {
  const WeeklyGoalProgress({required this.goal, required this.done});

  final int goal;
  final int done;

  double get ratio => goal == 0 ? 0 : (done / goal).clamp(0.0, 1.0);

  bool get isReached => done >= goal;
}
