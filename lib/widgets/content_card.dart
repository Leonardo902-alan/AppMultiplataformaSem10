import 'package:flutter/material.dart';

import '../models/content_item.dart';
import '../theme/app_theme.dart';
import 'poster_image.dart';

/// [Card] estilo lista HBO para el catálogo vertical
class ContentCard extends StatelessWidget {
  const ContentCard({
    super.key,
    required this.item,
    required this.onTap,
  });

  final ContentItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Ink(
            decoration: BoxDecoration(
              color: AppTheme.hboCard,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.horizontal(left: Radius.circular(8)),
                  child: SizedBox(
                    width: 100,
                    height: 140,
                    child: PosterImage(item: item),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.categoria.toUpperCase(),
                          style: AppTheme.fontEtiqueta.copyWith(
                            color: AppTheme.hboAccent,
                            fontSize: 10,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.titulo,
                          style: AppTheme.fontTitulo.copyWith(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.descripcion,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.fontCuerpo.copyWith(
                            fontSize: 11,
                            color: AppTheme.hboMuted,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            _Badge(
                              icon: Icons.workspace_premium_outlined,
                              label: item.planRequerido,
                              color: AppTheme.hboPurple,
                            ),
                            const SizedBox(width: 8),
                            _Badge(
                              icon: item.usaImagenLocal ? Icons.sd_storage_outlined : Icons.cloud_outlined,
                              label: item.usaImagenLocal ? 'Local' : 'Nube',
                              color: item.usaImagenLocal
                                  ? const Color(0xFF4ADE80)
                                  : const Color(0xFF60A5FA),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Icon(
                    Icons.play_circle_fill_rounded,
                    color: AppTheme.hboPurple.withValues(alpha: 0.9),
                    size: 36,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.icon, required this.label, required this.color});

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTheme.fontCuerpo.copyWith(fontSize: 9, color: color, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
