import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/supabase_client_provider.dart';
import '../../data/models/bible_user_data.dart';
import '../../data/repositories/bible_repository.dart';
import '../../data/repositories/bible_user_data_repository.dart';
import '../../../../core/services/bible_api_service.dart';

final bibleRepositoryProvider = Provider<BibleRepository>((ref) {
  return BibleRepository(BibleApiService());
});

final bibleUserDataRepositoryProvider = Provider<BibleUserDataRepository>((
  ref,
) {
  return BibleUserDataRepository(
    supabaseClient: ref.watch(supabaseClientProvider),
  );
});

final bibleUserDataProvider =
    AsyncNotifierProvider<BibleUserDataController, BibleUserData>(
      BibleUserDataController.new,
    );

class BibleUserDataController extends AsyncNotifier<BibleUserData> {
  late BibleUserDataRepository _repository;
  Timer? _syncRetryTimer;
  bool _syncInProgress = false;

  @override
  Future<BibleUserData> build() {
    ref.onDispose(() => _syncRetryTimer?.cancel());
    _repository = ref.watch(bibleUserDataRepositoryProvider);
    return _load();
  }

  Future<BibleUserData> _load() async {
    final data = await _repository.load();
    if (data.syncPending) _scheduleSyncRetry();
    return data;
  }

  Future<void> setTranslation(String translationId) async {
    await _save(
      state.requireValue.copyWith(selectedTranslationId: translationId),
    );
  }

  Future<void> setReadingPreferences({
    required double fontSize,
    required double lineSpacing,
  }) async {
    await _save(
      state.requireValue.copyWith(fontSize: fontSize, lineSpacing: lineSpacing),
    );
  }

  Future<void> recordReading({
    required String translationId,
    required String bookUsfm,
    required int chapter,
  }) async {
    final now = DateTime.now().toUtc();
    final location = BibleReadingLocation(
      translationId: translationId,
      bookUsfm: bookUsfm,
      chapter: chapter,
      readAt: now,
    );
    final history = [
      location,
      ...state.requireValue.readingHistory.where(
        (item) => item.key != location.key,
      ),
    ];
    await _save(
      state.requireValue.copyWith(
        selectedTranslationId: translationId,
        readingHistory: history.take(100).toList(),
      ),
    );
  }

  Future<void> updateVerse({
    required String translationId,
    required String bookUsfm,
    required int chapter,
    required int verse,
    bool? isBookmarked,
    String? highlightColor,
    bool clearHighlight = false,
    String? note,
  }) async {
    final data = state.requireValue;
    final annotation = BibleVerseAnnotation(
      translationId: translationId,
      bookUsfm: bookUsfm,
      chapter: chapter,
      verse: verse,
      isBookmarked:
          isBookmarked ??
          data
              .annotations[bibleVerseKey(
                translationId,
                bookUsfm,
                chapter,
                verse,
              )]
              ?.isBookmarked ??
          false,
      highlightColor: clearHighlight
          ? null
          : highlightColor ??
                data
                    .annotations[bibleVerseKey(
                      translationId,
                      bookUsfm,
                      chapter,
                      verse,
                    )]
                    ?.highlightColor,
      note:
          note ??
          data
              .annotations[bibleVerseKey(
                translationId,
                bookUsfm,
                chapter,
                verse,
              )]
              ?.note ??
          '',
    );
    final annotations = {...data.annotations};
    if (annotation.isEmpty) {
      annotations.remove(annotation.key);
    } else {
      annotations[annotation.key] = annotation;
    }
    await _save(data.copyWith(annotations: annotations));
  }

  Future<void> retrySync() async {
    await _save(state.requireValue);
  }

  Future<void> _save(BibleUserData data) async {
    _syncInProgress = true;
    try {
      await _repository.save(data);
      state = AsyncData(data.copyWith(syncPending: false, syncError: ''));
      _syncRetryTimer?.cancel();
      _syncRetryTimer = null;
    } on BibleUserDataException catch (error) {
      if (error.locallySaved) {
        state = AsyncData(
          data.copyWith(syncPending: true, syncError: error.message),
        );
        _scheduleSyncRetry();
      }
      rethrow;
    } finally {
      _syncInProgress = false;
    }
  }

  void _scheduleSyncRetry() {
    _syncRetryTimer ??= Timer.periodic(const Duration(seconds: 30), (_) {
      if (_syncInProgress ||
          !state.hasValue ||
          !state.requireValue.syncPending) {
        return;
      }
      unawaited(_retryQuietly());
    });
  }

  Future<void> _retryQuietly() async {
    try {
      await retrySync();
    } on BibleUserDataException {
      // The pending state remains visible and the periodic retry stays active.
    }
  }
}
