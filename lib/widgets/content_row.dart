import 'package:flutter/material.dart';

import '../models/content_item.dart';
import 'poster_tile.dart';
import 'section_header.dart';

/// Fila horizontal de pósters con [ListView]
class ContentRow extends StatelessWidget {
  const ContentRow({
    super.key,
    required this.titulo,
    this.subtitulo,
    required this.items,
    required this.onItemTap,
  });

  final String titulo;
  final String? subtitulo;
  final List<ContentItem> items;
  final void Function(ContentItem item) onItemTap;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(titulo: titulo, subtitulo: subtitulo),
        SizedBox(
          height: 210,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = items[index];
              return PosterTile(
                item: item,
                onTap: () => onItemTap(item),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
