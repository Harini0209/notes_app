import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../repositories/auth_repository.dart';
import 'supabase_provider.dart';

// Provider for AuthRepository
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return AuthRepository(supabase: supabase);
});

// Provider for current logged-in user ID
final currentUserIdProvider = Provider<String>((ref) {
  final user = Supabase.instance.client.auth.currentUser;
  if (user == null) {
    throw Exception('User not logged in');
  }
  return user.id;
});
