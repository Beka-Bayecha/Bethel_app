import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/services/supabase_guest_auth.dart';
import '../models/growth_data.dart';

class GrowthRepositoryException implements Exception {
  const GrowthRepositoryException(this.cause, {this.locallySaved = false});

  final Object cause;
  final bool locallySaved;

  @override
  String toString() => 'Growth data storage failed: $cause';
}

class GrowthRepository {
  static const _storageKey = 'growth_data_v1';
  static const _localUpdatedAtKey = 'growth_data_updated_at_v1';
  static const _remoteTable = 'growth_records';
  static const _remotePayloadColumn = 'payload';

  GrowthRepository({this.supabaseClient});

  final SupabaseClient? supabaseClient;

  Future<GrowthData> load() async {
    try {
      final localData = await _loadLocal();
      final localUpdatedAt = await _loadLocalUpdatedAt();
      final client = supabaseClient;
      if (client == null) return localData;

      try {
        final userId = await SupabaseGuestAuth(client).requireUserId();
        final row = await client
            .from(_remoteTable)
            .select(_remotePayloadColumn)
            .eq('user_id', userId)
            .maybeSingle();

        if (row == null) {
          final updatedAt = localUpdatedAt ?? DateTime.now().toUtc();
          await _saveRemote(client, userId, localData, updatedAt);
          await _saveLocal(localData, updatedAt: updatedAt);
          return localData;
        }

        final remoteUpdatedAt = DateTime.parse(row['updated_at'] as String);
        if (localUpdatedAt != null && localUpdatedAt.isAfter(remoteUpdatedAt)) {
          await _saveRemote(client, userId, localData, localUpdatedAt);
          return localData;
        }

        final data = GrowthData.fromJson(
          Map<String, dynamic>.from(row[_remotePayloadColumn] as Map),
        );
        await _saveLocal(data, updatedAt: remoteUpdatedAt);
        return data;
      } on Exception catch (error) {
        return localData.copyWith(
          syncPending: true,
          syncError: GrowthRepositoryException(error).toString(),
        );
      }
    } on Exception catch (error, stackTrace) {
      if (error is GrowthRepositoryException) rethrow;
      Error.throwWithStackTrace(GrowthRepositoryException(error), stackTrace);
    }
  }

  Future<void> save(GrowthData data) async {
    final updatedAt = DateTime.now().toUtc();
    try {
      await _saveLocal(data, updatedAt: updatedAt);
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(GrowthRepositoryException(error), stackTrace);
    }

    final client = supabaseClient;
    if (client == null) return;

    try {
      final userId = await SupabaseGuestAuth(client).requireUserId();
      await _saveRemote(client, userId, data, updatedAt);
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
        GrowthRepositoryException(error, locallySaved: true),
        stackTrace,
      );
    }
  }

  Future<GrowthData> _loadLocal() async {
    final preferences = await SharedPreferences.getInstance();
    final encoded = preferences.getString(_storageKey);
    if (encoded == null) return GrowthData.empty();

    final decoded = jsonDecode(encoded);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Invalid growth data');
    }

    return GrowthData.fromJson(decoded);
  }

  Future<void> _saveLocal(
    GrowthData data, {
    required DateTime updatedAt,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    final dataStored = await preferences.setString(
      _storageKey,
      jsonEncode(data.toJson()),
    );
    final timestampStored = await preferences.setString(
      _localUpdatedAtKey,
      updatedAt.toUtc().toIso8601String(),
    );
    if (!dataStored || !timestampStored) {
      throw Exception('Unable to save local growth data');
    }
  }

  Future<void> _saveRemote(
    SupabaseClient client,
    String userId,
    GrowthData data,
    DateTime updatedAt,
  ) async {
    await client.from(_remoteTable).upsert({
      'user_id': userId,
      _remotePayloadColumn: data.toJson(),
      'updated_at': updatedAt.toUtc().toIso8601String(),
    });
  }

  Future<DateTime?> _loadLocalUpdatedAt() async {
    final preferences = await SharedPreferences.getInstance();
    final value = preferences.getString(_localUpdatedAtKey);
    return value == null ? null : DateTime.parse(value);
  }

}
