import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/church_directory_item.dart';

class ChurchDirectoryRepositoryException implements Exception {
  const ChurchDirectoryRepositoryException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ChurchDirectoryRepository {
  const ChurchDirectoryRepository(this._client);

  final SupabaseClient? _client;

  Future<List<ChurchDirectoryItem>> getChurches({String cityQuery = ''}) async {
    final client = _requireClient();
    try {
      var query = client
          .from('churches')
          .select('id, name, city, region, address, description')
          .eq('is_published', true);
      final normalizedQuery = cityQuery.trim();
      if (normalizedQuery.isNotEmpty) {
        query = query.ilike('city', '%$normalizedQuery%');
      }

      final rows = await query.order('name').limit(100);
      return rows
          .map(
            (row) =>
                ChurchDirectoryItem.fromJson(Map<String, dynamic>.from(row)),
          )
          .toList();
    } on ChurchDirectoryRepositoryException {
      rethrow;
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
        ChurchDirectoryRepositoryException(error.toString()),
        stackTrace,
      );
    }
  }

  Future<List<ChurchEvent>> getUpcomingEvents() async {
    final client = _requireClient();
    try {
      final rows = await client
          .from('church_events')
          .select(
            'id, title, description, starts_at, venue, '
            'churches(name, city)',
          )
          .eq('is_published', true)
          .gte('starts_at', DateTime.now().toUtc().toIso8601String())
          .order('starts_at')
          .limit(100);
      return rows
          .map((row) => ChurchEvent.fromJson(Map<String, dynamic>.from(row)))
          .toList();
    } on ChurchDirectoryRepositoryException {
      rethrow;
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
        ChurchDirectoryRepositoryException(error.toString()),
        stackTrace,
      );
    }
  }

  SupabaseClient _requireClient() {
    final client = _client;
    if (client == null) {
      throw const ChurchDirectoryRepositoryException(
        'Supabase is not configured for this application.',
      );
    }
    return client;
  }
}
