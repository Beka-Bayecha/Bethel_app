String normalizeSupabaseProjectUrl(String configuredUrl) {
  final uri = Uri.tryParse(configuredUrl);
  if (uri == null ||
      !uri.hasScheme ||
      uri.host.isEmpty ||
      (uri.scheme != 'https' && uri.scheme != 'http')) {
    throw FormatException('SUPABASE_URL must be an HTTP(S) project URL');
  }

  final segments = uri.pathSegments.where((segment) => segment.isNotEmpty);
  final pathSegments = segments.toList();
  final restIndex = pathSegments.indexOf('rest');
  final projectSegments =
      restIndex >= 0 &&
          restIndex + 1 < pathSegments.length &&
          pathSegments[restIndex + 1] == 'v1'
      ? pathSegments.take(restIndex)
      : pathSegments;
  final projectPath = projectSegments.isEmpty
      ? ''
      : '/${projectSegments.join('/')}';

  return Uri(
    scheme: uri.scheme,
    host: uri.host,
    port: uri.hasPort ? uri.port : null,
    path: projectPath,
  ).toString();
}
