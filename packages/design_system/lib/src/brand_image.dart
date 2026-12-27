import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

/// A picture from the server, kept on the device for offline use. Shows
/// [icon] while there is no picture or it cannot be loaded.
class BrandImage extends StatelessWidget {
  const BrandImage({
    required this.url,
    required this.icon,
    this.fit = BoxFit.cover,
    this.cacheKey,
    this.semanticLabel,
    super.key,
  });

  final String? url;
  final IconData icon;
  final BoxFit fit;

  /// Set it when [url] changes although the picture does not.
  final String? cacheKey;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final placeholder = ColoredBox(
      color: colors.surfaceContainerHighest,
      child: Center(child: Icon(icon, color: colors.onSurfaceVariant)),
    );
    final url = this.url;
    if (url == null) return placeholder;
    return Semantics(
      image: true,
      label: semanticLabel,
      child: LayoutBuilder(
        builder: (context, constraints) => CachedNetworkImage(
          imageUrl: url,
          cacheKey: cacheKey,
          fit: fit,
          width: constraints.maxWidth.isFinite ? constraints.maxWidth : null,
          height: constraints.maxHeight.isFinite ? constraints.maxHeight : null,
          // Decoding at the shown size keeps long lists light on memory.
          memCacheWidth: constraints.maxWidth.isFinite
              ? (constraints.maxWidth * MediaQuery.devicePixelRatioOf(context))
                    .ceil()
              : null,
          fadeInDuration: const Duration(milliseconds: 150),
          placeholder: (_, _) => placeholder,
          errorWidget: (_, _, _) => placeholder,
        ),
      ),
    );
  }
}
