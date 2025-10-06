import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/note.dart';

class NotesRepository {
  final SupabaseClient supabase;

  NotesRepository({required this.supabase});

  // Fetch all notes for a user
  Future<List<Note>> getNotes(String userId) async {
    try {
      final data = await supabase.from('notes').select().eq('user_id', userId)
          as List<dynamic>;
      return data.map((json) => Note.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch notes: $e');
    }
  }

  // Stream notes for real-time updates
  Stream<List<Note>> getNotesStream(String userId) {
    return supabase
        .from('notes')
        .stream(primaryKey: ['id'])
        .eq('user_id', userId)
        .map((event) => event.map((json) => Note.fromJson(json)).toList());
  }

  // Add a new note
  Future<void> createNote(String userId, String title, String content) async {
    final note = Note(
      id: '', // optional if your table auto-generates IDs
      userId: userId,
      title: title,
      content: content,
      createdAt: DateTime.now(),
    );
    try {
      await supabase.from('notes').insert(note.toJson());
    } catch (e) {
      throw Exception('Failed to create note: $e');
    }
  }

  // Update a note
  Future<void> updateNote(String noteId, String title, String content) async {
    try {
      await supabase
          .from('notes')
          .update({'title': title, 'content': content}).eq('id', noteId);
    } catch (e) {
      throw Exception('Failed to update note: $e');
    }
  }

  // Delete a note
  Future<void> deleteNote(String noteId) async {
    try {
      await supabase.from('notes').delete().eq('id', noteId);
    } catch (e) {
      throw Exception('Failed to delete note: $e');
    }
  }
}
