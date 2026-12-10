import 'package:flutter/material.dart';

import '../../../../core/utils/turkish_date_formatter.dart';
import '../../../notes/domain/note_title.dart';
import '../../domain/models/profile_activity.dart';

List<ProfileActivity> toProfileActivities(
  List<Map<String, dynamic>> rows,
  DateTime now, {
  int limit = 5,
}) {
  return rows.take(limit).map((row) {
    final type = row['type'] as String? ?? '';
    final title = noteTitleFrom(row['content'] as String? ?? '');
    final label = title.isEmpty ? 'Not' : title;
    final createdAt = DateTime.parse(row['created_at'] as String).toLocal();

    return ProfileActivity(
      icon: _iconFor(type),
      title: _titleFor(type, label),
      timeLabel: _timeLabel(createdAt, now),
      tone: type == 'scanned_page'
          ? ProfileActivityTone.primary
          : ProfileActivityTone.neutral,
    );
  }).toList();
}

String _titleFor(String type, String label) {
  return switch (type) {
    'voice_note' => 'Sesli not eklendi: $label',
    'scanned_page' => '"$label" tarandı',
    _ => '"$label" notu eklendi',
  };
}

IconData _iconFor(String type) {
  return switch (type) {
    'voice_note' => Icons.mic_none_rounded,
    'scanned_page' => Icons.photo_camera_outlined,
    _ => Icons.edit_note_rounded,
  };
}

String _timeLabel(DateTime createdAt, DateTime now) {
  final time =
      '${createdAt.hour.toString().padLeft(2, '0')}:${createdAt.minute.toString().padLeft(2, '0')}';
  final day = TurkishDateFormatter.relativeDay(createdAt, now);
  return day == 'Bugün' || day == 'Dün' ? '$day, $time' : day;
}
