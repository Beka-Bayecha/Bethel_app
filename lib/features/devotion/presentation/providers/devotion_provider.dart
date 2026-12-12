import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/supabase_client_provider.dart';
import '../../data/models/daily_devotional.dart';
import '../../data/repositories/devotion_repository.dart';

final devotionRepositoryProvider = Provider<DevotionRepository>((ref) {
  return DevotionRepository(ref.watch(supabaseClientProvider));
});

final dailyDevotionalProvider =
    FutureProvider.family<DailyDevotionPageData?, String>((ref, locale) {
      return ref.watch(devotionRepositoryProvider).loadDaily(locale);
    });
