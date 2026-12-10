import '../note_title.dart';

class NoteItem {
  const NoteItem({
    required this.id,
    required this.type,
    required this.content,
    required this.createdAt,
    this.courseId,
  });

  factory NoteItem.fromRow(Map<String, dynamic> row) {
    return NoteItem(
      id: row['id'].toString(),
      courseId: row['subject_id'] as String?,
      type: row['type'] as String? ?? '',
      content: row['content'] as String? ?? '',
      createdAt: DateTime.parse(row['created_at'] as String).toLocal(),
    );
  }

  final String id;
  final String? courseId;
  final String type;
  final String content;
  final DateTime createdAt;

  String get title {
    final value = noteTitleFrom(content);
    return value.isEmpty ? 'Not' : value;
  }

  bool get isVoice => type == 'voice_note';

  NoteItem withContent(String value) {
    return NoteItem(
      id: id,
      courseId: courseId,
      type: type,
      content: value,
      createdAt: createdAt,
    );
  }
}
