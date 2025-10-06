import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

class NotesRepository {
  final supabase = Supabase.instance.client;

  /// Add a new note
  Future<void> addNote(String title, String content) async {
    final uuid = Uuid();
    final userId = supabase.auth.currentUser?.id;

    if (userId == null) {
      throw Exception("User not logged in");
    }

    final note = {
      'id': uuid.v4(), // ✅ valid UUID
      'title': title,
      'content': content,
      'user_id': userId,
    };

    await supabase.from('notes').insert(note);
  }

  /// Edit an existing note
  Future<void> editNote(String id, String title, String content) async {
    await supabase.from('notes').update({
      'title': title,
      'content': content,
    }).eq('id', id);
  }

  /// Delete a note
  Future<void> deleteNote(String id) async {
    await supabase.from('notes').delete().eq('id', id);
  }

  /// Get all notes for the current user
  Future<List<Map<String, dynamic>>> getNotes() async {
    final userId = supabase.auth.currentUser?.id;

    if (userId == null) {
      throw Exception("User not logged in");
    }

    final response = await supabase
        .from('notes')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    // response is already a List<dynamic>
    return (response as List).cast<Map<String, dynamic>>();
  }
}

// --- Providers ---
final notesRepositoryProvider = Provider<NotesRepository>((ref) {
  return NotesRepository();
});

final notesActionProvider = Provider<NotesRepository>((ref) {
  return ref.read(notesRepositoryProvider);
});

final notesListProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final repo = ref.read(notesRepositoryProvider);
  return repo.getNotes();
});
