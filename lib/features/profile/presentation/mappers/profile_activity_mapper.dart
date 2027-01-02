import 'package:flutter/material.dart';

import '../../../../core/utils/app_date_formatter.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../notes/domain/note_title.dart';
import '../../domain/models/profile_activity.dart';

List<ProfileActivity> toProfileActivities(
  List<Map<String, dynamic>> rows,
  AppLocalizations l10n,
  AppDateFormatter dates,
  DateTime now, {
  int limit = 5,
}) {
  return rows.take(limit).map((row) {
    final type = row['type'] as String? ?? '';
    final title = noteTitleFrom(row['content'] as String? ?? '');
    final label = title.isEmpty ? l10n.noteFallbackTitle : title;
    final createdAt = DateTime.parse(row['created_at'] as String).toLocal();

    return ProfileActivity(
      icon: _iconFor(type),
      title: _titleFor(type, label, l10n),
      timeLabel: dates.relativeDayWithTime(createdAt, now),
      tone: type == 'scanned_page'
          ? ProfileActivityTone.primary
          : ProfileActivityTone.neutral,
    );
  }).toList();
}

String _titleFor(String type, String label, AppLocalizations l10n) {
  return switch (type) {
    'voice_note' => l10n.profileActivityVoice(label),
    'scanned_page' => l10n.profileActivityScanned(label),
    _ => l10n.profileActivityNote(label),
  };
}

IconData _iconFor(String type) {
  return switch (type) {
    'voice_note' => Icons.mic_none_rounded,
    'scanned_page' => Icons.photo_camera_outlined,
    _ => Icons.edit_note_rounded,
  };
}
