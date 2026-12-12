import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/supabase_client_provider.dart';
import '../../data/repositories/bethel_ai_repository.dart';

final bethelAiRepositoryProvider = Provider<BethelAiRepository>((ref) {
  return BethelAiRepository(ref.watch(supabaseClientProvider));
});
