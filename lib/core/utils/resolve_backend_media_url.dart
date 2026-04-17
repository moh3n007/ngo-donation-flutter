/// Turns relative API paths into absolute URLs using [apiBaseUrl].
///
/// Absolute `http`/`https` URLs are returned unchanged.
Uri? resolveBackendMediaUrl(String? raw, String apiBaseUrl) {
  final t = raw?.trim() ?? '';
  if (t.isEmpty) {
    return null;
  }
  final direct = Uri.tryParse(t);
  if (direct != null &&
      direct.hasScheme &&
      (direct.scheme == 'http' || direct.scheme == 'https') &&
      direct.host.isNotEmpty) {
    return direct;
  }
  final base = Uri.parse(apiBaseUrl.trim());
  final path = t.startsWith('/') ? t : '/$t';
  return base.resolve(path);
}

bool shouldAttachBearerForUrl(Uri imageUri, String apiBaseUrl) {
  final api = Uri.parse(apiBaseUrl.trim());
  return imageUri.host == api.host &&
      imageUri.scheme == api.scheme &&
      imageUri.port == api.port;
}
