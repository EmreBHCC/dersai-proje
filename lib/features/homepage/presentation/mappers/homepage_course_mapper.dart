import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/utils/turkish_date_formatter.dart';
import '../../../courses/domain/models/course_model.dart';
import '../../../courses/presentation/mappers/course_display_mapper.dart';
import '../../../courses/presentation/mappers/course_icon_mapper.dart';
import '../../domain/models/course.dart';

final DateTime _referenceMonday = DateTime(2024, 1, 1);

List<Course> toHomepageCourses(
  List<CourseModel> models,
  Map<String, int> noteCounts,
  AppThemeExtension appColors,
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
      scheduleLabel: _scheduleLabel(model),
      isToday: model.isHeldOn(now),
    );
  }).toList();
}

String? _scheduleLabel(CourseModel model) {
  final days = [
    for (var offset = 0; offset < 7; offset++)
      if (model.isHeldOn(_referenceMonday.add(Duration(days: offset))))
        TurkishDateFormatter.weekdaysShort[offset],
  ];
  return days.isEmpty ? null : days.join(', ');
}
