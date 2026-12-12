import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/supabase_client_provider.dart';
import '../../data/models/saved_devotional.dart';
import '../../data/repositories/bookmarks_repository.dart';

final bookmarksRepositoryProvider = Provider<BookmarksRepository>((ref) {
  return BookmarksRepository(ref.watch(supabaseClientProvider));
});

final savedDevotionalsProvider = FutureProvider<List<SavedDevotional>>((ref) {
  return ref.watch(bookmarksRepositoryProvider).getSavedItems();
});
