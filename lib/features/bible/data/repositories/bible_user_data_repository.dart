import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/services/supabase_guest_auth.dart';
import '../models/bible_user_data.dart';

class BibleUserDataException implements Exception {
  const BibleUserDataException(this.message, {this.locallySaved = false});

  final String message;
  final bool locallySaved;

  @override
  String toString() => message;
}

class BibleUserDataRepository {
  const BibleUserDataRepository({required this.supabaseClient});

  static const _storageKey = 'bible_user_data_v1';
  static const _updatedAtKey = 'bible_user_data_updated_at_v1';
  static const _remoteTable = 'bible_user_data';

  final SupabaseClient? supabaseClient;

  Future<BibleUserData> load() async {
    final localData = await _loadLocal();
    final localUpdatedAt = await _loadLocalUpdatedAt();
    final client = supabaseClient;
    if (client == null) return localData;

    try {
      final userId = await SupabaseGuestAuth(client).requireUserId();
      final row = await client
          .from(_remoteTable)
          .select('payload, updated_at')
          .eq('user_id', userId)
          .maybeSingle();

      if (row == null) {
        final timestamp = localUpdatedAt ?? DateTime.now().toUtc();
        await _saveRemote(client, userId, localData, timestamp);
        await _saveLocal(localData, updatedAt: timestamp);
        return localData;
      }

      final remoteUpdatedAt = DateTime.parse(row['updated_at'] as String);
      if (localUpdatedAt != null && localUpdatedAt.isAfter(remoteUpdatedAt)) {
        await _saveRemote(client, userId, localData, localUpdatedAt);
        return localData;
      }

      final payload = row['payload'];
      if (payload is! Map) {
        throw const FormatException('Invalid remote Bible data.');
      }
      final remoteData = BibleUserData.fromJson(
        Map<String, dynamic>.from(payload),
      );
      await _saveLocal(remoteData, updatedAt: remoteUpdatedAt);
      return remoteData;
    } on Exception catch (error) {
      return localData.copyWith(
        syncPending: true,
        syncError: BibleUserDataException(error.toString()).toString(),
      );
    }
  }

  Future<void> save(BibleUserData data) async {
    final updatedAt = DateTime.now().toUtc();
    try {
      await _saveLocal(data, updatedAt: updatedAt);
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
        BibleUserDataException('Bible data could not be saved: $error'),
        stackTrace,
      );
    }

    final client = supabaseClient;
    if (client == null) return;

    try {
      final userId = await SupabaseGuestAuth(client).requireUserId();
      await _saveRemote(client, userId, data, updatedAt);
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
        BibleUserDataException(
          'Saved on this device; cloud sync is pending: $error',
          locallySaved: true,
        ),
        stackTrace,
      );
    }
  }

  Future<BibleUserData> _loadLocal() async {
    final preferences = await SharedPreferences.getInstance();
    final encoded = preferences.getString(_storageKey);
    if (encoded == null) return BibleUserData.empty();

    final decoded = jsonDecode(encoded);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Invalid local Bible data.');
    }
    return BibleUserData.fromJson(decoded);
  }

  Future<DateTime?> _loadLocalUpdatedAt() async {
    final preferences = await SharedPreferences.getInstance();
    final encoded = preferences.getString(_updatedAtKey);
    return encoded == null ? null : DateTime.parse(encoded);
  }

  Future<void> _saveLocal(
    BibleUserData data, {
    required DateTime updatedAt,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    final dataStored = await preferences.setString(
      _storageKey,
      jsonEncode(data.toJson()),
    );
    final timestampStored = await preferences.setString(
      _updatedAtKey,
      updatedAt.toUtc().toIso8601String(),
    );
    if (!dataStored || !timestampStored) {
      throw Exception('Unable to persist Bible data on this device.');
    }
  }

  Future<void> _saveRemote(
    SupabaseClient client,
    String userId,
    BibleUserData data,
    DateTime updatedAt,
  ) async {
    await client.from(_remoteTable).upsert({
      'user_id': userId,
      'payload': data.toJson(),
      'updated_at': updatedAt.toUtc().toIso8601String(),
    });
  }
}
