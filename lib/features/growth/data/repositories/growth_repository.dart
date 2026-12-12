import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/growth_data.dart';

class GrowthRepositoryException implements Exception {
  const GrowthRepositoryException(this.cause);

  final Object cause;

  @override
  String toString() => 'Growth data storage failed: $cause';
}

class GrowthRepository {
  static const _storageKey = 'growth_data_v1';

  Future<GrowthData> load() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final encoded = preferences.getString(_storageKey);
      if (encoded == null) return GrowthData.empty();

      final decoded = jsonDecode(encoded);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Invalid growth data');
      }

      return GrowthData.fromJson(decoded);
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(GrowthRepositoryException(error), stackTrace);
    }
  }

  Future<void> save(GrowthData data) async {
    try {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setString(_storageKey, jsonEncode(data.toJson()));
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(GrowthRepositoryException(error), stackTrace);
    }
  }
}
