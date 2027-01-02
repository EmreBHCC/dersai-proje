import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/utils/app_date_formatter.dart';
import '../../../courses/domain/models/course_model.dart';
import '../../../courses/presentation/mappers/course_display_mapper.dart';
import '../../../courses/presentation/mappers/course_icon_mapper.dart';
import '../../domain/models/course.dart';

final DateTime _referenceMonday = DateTime(2024, 1, 1);

List<Course> toHomepageCourses(
  List<CourseModel> models,
  Map<String, int> noteCounts,
  AppThemeExtension appColors,
  AppDateFormatter dates,
  DateTime now,
) {
  return models.map((model) {
    final key = model.id ?? model.dersAdi;
    return Course(
      id: key,
      name: model.dersAdi,
      icon: courseIconFor(model.dersAdi),
      color: courseColorFor(key, appColors),
      noteCount: noteCounts[key] ?? 0,
      scheduleLabel: _scheduleLabel(model, dates),
      isToday: model.isHeldOn(now),
    );
  }).toList();
}

String? _scheduleLabel(CourseModel model, AppDateFormatter dates) {
  final days = [
    for (var offset = 0; offset < 7; offset++)
      if (model.isHeldOn(_referenceMonday.add(Duration(days: offset))))
        dates.weekdayShort(_referenceMonday.add(Duration(days: offset))),
  ];
  return days.isEmpty ? null : days.join(', ');
}
