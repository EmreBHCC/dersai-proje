import 'package:flutter/material.dart';

import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/utils/app_date_formatter.dart';
import '../../../courses/domain/models/course_model.dart';
import '../../../courses/presentation/mappers/course_display_mapper.dart';
import '../../../notes/domain/note_title.dart';
import '../../domain/models/recent_note.dart';

List<RecentNote> toRecentNotes(
  List<Map<String, dynamic>> rows,
  Map<String, CourseModel> coursesById,
  AppThemeExtension appColors,
  AppDateFormatter dates,
  String fallbackTitle,
  DateTime now,
) {
  return rows.map((row) {
    final id = row['id'].toString();
    final subjectId = row['subject_id'] as String?;
    final content = row['content'] as String? ?? '';
    final typeIcon = _iconOf(row['type'] as String? ?? '');
    final title = noteTitleFrom(content);
    final createdAt = DateTime.parse(row['created_at'] as String).toLocal();

    return RecentNote(
      id: id,
      title: title.isEmpty ? fallbackTitle : title,
      typeIcon: typeIcon,
      dayLabel: dates.relativeDay(createdAt, now),
      courseName: subjectId == null ? null : coursesById[subjectId]?.dersAdi,
      accentColor: courseColorFor(subjectId ?? id, appColors),
    );
  }).toList();
}

IconData _iconOf(String type) {
  return switch (type) {
    'voice_note' => Icons.mic_rounded,
    'scanned_page' => Icons.document_scanner_rounded,
    _ => Icons.description_rounded,
  };
}
