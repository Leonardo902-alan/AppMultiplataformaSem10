import 'package:flutter/material.dart';

import '../models/content_item.dart';
import '../theme/app_theme.dart';
import 'poster_image.dart';

/// Póster vertical para filas horizontales (estilo streaming)
class PosterTile extends StatelessWidget {
  const PosterTile({
    super.key,
    required this.item,
    required this.onTap,
    this.width = 120,
    this.height = 180,
  });

  final ContentItem item;
  final VoidCallback onTap;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.hboPurple.withValues(alpha: 0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    PosterImage(item: item),
                    if (item.esDestacado)
                      Positioned(
                        top: 6,
                        left: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppTheme.hboPurple,
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: Text(
                            'TOP',
                            style: AppTheme.fontCuerpo.copyWith(
                              fontSize: 8,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item.titulo,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.fontCuerpo.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Text(
              item.categoria,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.fontEtiqueta.copyWith(
                fontSize: 10,
                color: AppTheme.hboMuted,
                fontStyle: FontStyle.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
