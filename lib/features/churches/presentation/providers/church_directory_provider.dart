import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/supabase_client_provider.dart';
import '../../data/models/church_directory_item.dart';
import '../../data/repositories/church_directory_repository.dart';

final churchDirectoryRepositoryProvider = Provider<ChurchDirectoryRepository>((
  ref,
) {
  return ChurchDirectoryRepository(ref.watch(supabaseClientProvider));
});

final churchesProvider =
    FutureProvider.family<List<ChurchDirectoryItem>, String>((ref, cityQuery) {
      return ref
          .watch(churchDirectoryRepositoryProvider)
          .getChurches(cityQuery: cityQuery);
    });

final churchEventsProvider = FutureProvider<List<ChurchEvent>>((ref) {
  return ref.watch(churchDirectoryRepositoryProvider).getUpcomingEvents();
});
