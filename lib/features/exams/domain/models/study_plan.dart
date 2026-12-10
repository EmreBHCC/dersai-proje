class StudyTask {
  const StudyTask({required this.id, required this.date, required this.title});

  final String id;
  final DateTime date;
  final String title;
}

class StudyPlan {
  const StudyPlan({required this.tasks});

  final List<StudyTask> tasks;

  bool get isEmpty => tasks.isEmpty;

  List<DateTime> get days {
    final unique = <DateTime>{for (final task in tasks) task.date};
    return unique.toList()..sort();
  }

  List<StudyTask> tasksOn(DateTime day) {
    return tasks.where((task) => task.date == day).toList();
  }
}
