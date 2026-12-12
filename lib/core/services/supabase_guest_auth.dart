import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseGuestAuth {
  const SupabaseGuestAuth(this._client);

  final SupabaseClient _client;

  Future<String> requireUserId() async {
    final currentUser = _client.auth.currentUser;
    if (currentUser != null) return currentUser.id;

    final response = await _client.auth.signInAnonymously();
    final userId = response.user?.id;
    if (userId == null) {
      throw Exception('Supabase did not return an authenticated user');
    }

    return userId;
  }
}
