import 'package:flutter_test/flutter_test.dart';

import 'package:bethel/core/services/supabase_url.dart';

void main() {
  test('normalizes a Supabase REST endpoint to the project root', () {
    expect(
      normalizeSupabaseProjectUrl('https://project.supabase.co/rest/v1/'),
      'https://project.supabase.co',
    );
  });

  test('preserves a configured project URL path', () {
    expect(
      normalizeSupabaseProjectUrl('https://localhost:54321/custom'),
      'https://localhost:54321/custom',
    );
  });

  test('rejects a URL without an HTTP scheme', () {
    expect(
      () => normalizeSupabaseProjectUrl('project.supabase.co/rest/v1/'),
      throwsFormatException,
    );
  });
}
