import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app/bethel_app.dart';
import 'core/providers/supabase_client_provider.dart';
import 'core/services/supabase_url.dart';

const _defaultSupabaseUrl = 'https://nehccinywhzqbasxyekp.supabase.co';
const _defaultSupabasePublishableKey =
    'sb_publishable_zz_1HYOs_v5Y9ysSVtkjjg_ATe4jCvW';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: _defaultSupabaseUrl,
  );
  const explicitPublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );
  const legacyAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');
  const supabasePublishableKey = explicitPublishableKey != ''
      ? explicitPublishableKey
      : legacyAnonKey != ''
      ? legacyAnonKey
      : _defaultSupabasePublishableKey;

  SupabaseClient? supabaseClient;
  if (supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty) {
    await Supabase.initialize(
      url: normalizeSupabaseProjectUrl(supabaseUrl),
      publishableKey: supabasePublishableKey,
    );
    supabaseClient = Supabase.instance.client;
  }

  runApp(
    ProviderScope(
      overrides: [supabaseClientProvider.overrideWithValue(supabaseClient)],
      child: const BethelApp(),
    ),
  );
}
