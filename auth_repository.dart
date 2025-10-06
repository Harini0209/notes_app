import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {
  final SupabaseClient supabase;

  AuthRepository({required this.supabase});

  // Sign in with email & password
  Future<void> signIn(String email, String password) async {
    final response = await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
    if (response.session == null) {
      throw Exception('Failed to sign in');
    }
  }

  // Sign up with email & password
  Future<void> signUp(String email, String password) async {
    final response = await supabase.auth.signUp(
      email: email,
      password: password,
    );
    if (response.user == null) {
      throw Exception('Failed to sign up');
    }
  }

  // Sign out
  Future<void> signOut() async {
    await supabase.auth.signOut();
  }
}
