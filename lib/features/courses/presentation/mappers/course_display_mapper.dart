import 'package:flutter/material.dart';

import '../../../../app/theme/app_theme_extension.dart';
import '../../domain/models/course.dart';
import '../../domain/models/course_model.dart';
import 'course_icon_mapper.dart';

Course toDisplayCourse(CourseModel model, AppThemeExtension appColors) {
  final key = model.id ?? model.dersAdi;
  final hoca = model.dersHocasi;
  final gun = model.gun;
  final derslik = model.derslik;
  final scheduleTime = model.haftalikSaat != null
      ? '${model.haftalikSaat} saat/hafta'
      : 'Belirtilmedi';

  return Course(
    id: model.id ?? key,
    name: model.dersAdi,
    icon: courseIconFor(model.dersAdi),
    color: courseColorFor(key, appColors),
    instructor: (hoca != null && hoca.isNotEmpty)
        ? hoca
        : 'Öğretim üyesi eklenmedi',
    noteCount: 0,
    progress: 0,
    credit: model.kredi ?? 0,
    scheduleDay: (gun != null && gun.isNotEmpty) ? gun : 'Belirtilmedi',
    scheduleTime: scheduleTime,
    room: (derslik != null && derslik.isNotEmpty) ? derslik : 'Belirtilmedi',
    description: 'Bu ders için henüz açıklama eklenmedi.',
    materials: const [],
    notes: const [],
  );
}

Color courseColorFor(String courseKey, AppThemeExtension appColors) {
  final index = courseKey.hashCode.abs() % appColors.courseColors.length;
  return appColors.courseColors[index];
}
