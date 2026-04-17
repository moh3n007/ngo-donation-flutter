import 'package:flutter_test/flutter_test.dart';

import 'package:ngo_donation_app/core/utils/resolve_backend_media_url.dart';

void main() {
  const base = 'http://10.0.2.2:5049';

  test('resolveBackendMediaUrl returns null for empty', () {
    expect(resolveBackendMediaUrl(null, base), isNull);
    expect(resolveBackendMediaUrl('  ', base), isNull);
  });

  test('resolveBackendMediaUrl keeps absolute https URLs', () {
    final u = resolveBackendMediaUrl('https://cdn.example.com/a.png', base);
    expect(u?.toString(), 'https://cdn.example.com/a.png');
  });

  test('resolveBackendMediaUrl joins relative paths to api base', () {
    final u = resolveBackendMediaUrl('/files/x.png', base);
    expect(u?.toString(), 'http://10.0.2.2:5049/files/x.png');
  });

  test('shouldAttachBearerForUrl matches same host as API', () {
    final image = Uri.parse('http://10.0.2.2:5049/files/x.png');
    expect(shouldAttachBearerForUrl(image, base), isTrue);
    expect(
      shouldAttachBearerForUrl(Uri.parse('https://other.com/a.jpg'), base),
      isFalse,
    );
  });
}
