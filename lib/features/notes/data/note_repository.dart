import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../domain/models/note_model.dart';

class NoteRepository {
  final _supabase = Supabase.instance.client;

  Future<void> saveNote(NoteModel note) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('Kullanıcı bulunamadı');
    }
    await _supabase.from('notes').insert(note.toInsertJson(userId));
  }

  Future<List<Map<String, dynamic>>> fetchNotesForCourse(
    String subjectId,
  ) async {
    final response = await _supabase
        .from('notes')
        .select()
        .eq('subject_id', subjectId)
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(response as List);
  }

  Future<List<Map<String, dynamic>>> fetchAllNotes() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('Kullanıcı bulunamadı');
    }
    final response = await _supabase
        .from('notes')
        .select('id, subject_id, type, content, created_at')
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(response as List);
  }

  Future<void> updateNoteContent(String noteId, String content) async {
    await _supabase.from('notes').update({'content': content}).eq('id', noteId);
  }

  Future<void> deleteNote(String noteId) async {
    await _supabase.from('notes').delete().eq('id', noteId);
  }

  Future<List<Map<String, dynamic>>> fetchRecentNotes({int limit = 6}) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('Kullanıcı bulunamadı');
    }
    final response = await _supabase
        .from('notes')
        .select('id, subject_id, type, content, created_at')
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .limit(limit);

    return List<Map<String, dynamic>>.from(response as List);
  }

  Future<List<String>> fetchNoteTypes() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('Kullanıcı bulunamadı');
    }
    final response = await _supabase
        .from('notes')
        .select('type')
        .eq('user_id', userId);

    return (response as List)
        .map((row) => row['type'] as String? ?? '')
        .toList();
  }

  Future<List<DateTime>> fetchNoteDatesSince(DateTime from) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('Kullanıcı bulunamadı');
    }
    final response = await _supabase
        .from('notes')
        .select('created_at')
        .eq('user_id', userId)
        .gte('created_at', from.toUtc().toIso8601String());

    return (response as List)
        .map((row) => DateTime.parse(row['created_at'] as String).toLocal())
        .toList();
  }

  Future<Map<String, int>> fetchNoteCountsByCourse() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('Kullanıcı bulunamadı');
    }
    final response = await _supabase
        .from('notes')
        .select('subject_id')
        .eq('user_id', userId);

    final counts = <String, int>{};
    for (final row in response as List) {
      final subjectId = row['subject_id'] as String?;
      if (subjectId == null) continue;
      counts.update(subjectId, (count) => count + 1, ifAbsent: () => 1);
    }
    return counts;
  }

  Future<String> uploadAudio(File file) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('Kullanıcı bulunamadı');
    }
    final fileName = '$userId/${DateTime.now().millisecondsSinceEpoch}.m4a';
    await _supabase.storage.from('voice-notes').upload(fileName, file);
    return _supabase.storage.from('voice-notes').getPublicUrl(fileName);
  }
}
