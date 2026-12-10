import '../../../../app/theme/app_theme_extension.dart';
import '../../../courses/domain/models/course_model.dart';
import '../../../courses/presentation/mappers/course_display_mapper.dart';
import '../../domain/models/exam.dart';
import '../../domain/models/exam_model.dart';

Exam toDisplayExam(
  ExamModel model,
  Map<String, CourseModel> coursesById,
  AppThemeExtension appColors,
) {
  final course = coursesById[model.dersId];
  final time =
      '${model.tarihSaat.hour.toString().padLeft(2, '0')}:${model.tarihSaat.minute.toString().padLeft(2, '0')}';
  final konum = model.konum;
  final hoca = course?.dersHocasi;

  return Exam(
    id: model.id ?? '${model.dersId}-${model.tarihSaat.toIso8601String()}',
    courseId: model.dersId,
    title: model.sinavAdi,
    courseName: course?.dersAdi ?? 'Ders',
    courseColor: courseColorFor(model.dersId, appColors),
    date: model.tarihSaat,
    timeRange: time,
    location: (konum != null && konum.isNotEmpty) ? konum : 'Belirtilmedi',
    instructor: (hoca != null && hoca.isNotEmpty) ? hoca : '',
    description: model.aciklama ?? '',
    durationMinutes: model.sureDakika,
  );
}
