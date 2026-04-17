import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../di/providers.dart';
import '../utils/resolve_backend_media_url.dart';

/// Network image with placeholder, error fallback, disk caching, and optional
/// Bearer auth for same-origin API media (relative URLs resolved with [apiBaseUrl]).
class AppNetworkImage extends ConsumerStatefulWidget {
  const AppNetworkImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.borderRadius,
  });

  final String imageUrl;
  final BoxFit fit;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  @override
  ConsumerState<AppNetworkImage> createState() => _AppNetworkImageState();
}

class _AppNetworkImageState extends ConsumerState<AppNetworkImage> {
  late final Future<String?> _accessTokenFuture;

  @override
  void initState() {
    super.initState();
    _accessTokenFuture = ref.read(secureTokenStorageProvider).readAccessToken();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final env = ref.watch(environmentProvider);
    final resolved = resolveBackendMediaUrl(widget.imageUrl, env.apiBaseUrl);

    if (resolved == null) {
      return _Fallback(scheme: scheme, icon: Icons.hide_image_outlined);
    }

    return FutureBuilder<String?>(
      future: _accessTokenFuture,
      builder: (BuildContext context, AsyncSnapshot<String?> snap) {
        final token = snap.data;
        final headers =
            token != null &&
                token.isNotEmpty &&
                shouldAttachBearerForUrl(resolved, env.apiBaseUrl)
            ? <String, String>{'Authorization': 'Bearer $token'}
            : null;

        Widget child = CachedNetworkImage(
          imageUrl: resolved.toString(),
          fit: widget.fit,
          width: widget.width,
          height: widget.height,
          httpHeaders: headers,
          placeholder: (BuildContext context, String url) =>
              _Placeholder(scheme: scheme),
          errorWidget: (BuildContext context, String url, Object error) =>
              _Fallback(scheme: scheme, icon: Icons.broken_image_outlined),
        );

        if (widget.borderRadius != null) {
          child = ClipRRect(borderRadius: widget.borderRadius!, child: child);
        }

        return child;
      },
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.scheme});

  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: scheme.surfaceContainerHighest.withValues(alpha: 0.6),
      child: Center(
        child: SizedBox(
          width: 28,
          height: 28,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            color: scheme.primary,
          ),
        ),
      ),
    );
  }
}

class _Fallback extends StatelessWidget {
  const _Fallback({required this.scheme, required this.icon});

  final ColorScheme scheme;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
      child: Center(
        child: Icon(
          icon,
          size: 40,
          color: scheme.onSurfaceVariant.withValues(alpha: 0.65),
        ),
      ),
    );
  }
}
