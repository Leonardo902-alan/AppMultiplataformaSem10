import 'package:flutter/material.dart';

import '../models/content_item.dart';
import '../theme/app_theme.dart';

/// Imagen de póster (local o nube) con placeholder HBO
class PosterImage extends StatelessWidget {
  const PosterImage({
    super.key,
    required this.item,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  final ContentItem item;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final image = item.usaImagenLocal
        ? Image.asset(
            item.imagenLocal!,
            fit: fit,
            errorBuilder: (context, error, stackTrace) => _placeholder(),
          )
        : Image.network(
            item.imagenUrl ?? '',
            fit: fit,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return _placeholder(showLoader: true);
            },
            errorBuilder: (context, error, stackTrace) => _placeholder(),
          );

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: image);
    }
    return image;
  }

  Widget _placeholder({bool showLoader = false}) {
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.purpleGradient),
      child: Center(
        child: showLoader
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white54,
                ),
              )
            : const Icon(Icons.movie_filter_rounded, color: Colors.white38, size: 36),
      ),
    );
  }
}
