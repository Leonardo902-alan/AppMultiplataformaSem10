import 'package:flutter/material.dart';

import '../models/content_item.dart';
import '../theme/app_theme.dart';
import 'hbo_buttons.dart';
import 'poster_image.dart';

/// Hero destacado estilo HBO Max con carrusel
class FeaturedHero extends StatefulWidget {
  const FeaturedHero({
    super.key,
    required this.items,
    required this.onPlay,
    required this.onInfo,
  });

  final List<ContentItem> items;
  final void Function(ContentItem item) onPlay;
  final void Function(ContentItem item) onInfo;

  @override
  State<FeaturedHero> createState() => _FeaturedHeroState();
}

class _FeaturedHeroState extends State<FeaturedHero> {
  late final PageController _controller;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) return const SizedBox.shrink();

    final item = widget.items[_index];

    return SizedBox(
      height: 420,
      child: Stack(
        fit: StackFit.expand,
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: widget.items.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (context, i) {
              return PosterImage(item: widget.items[i]);
            },
          ),
          DecoratedBox(
            decoration: BoxDecoration(gradient: AppTheme.heroGradient),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Colors.black.withValues(alpha: 0.6),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 28,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.categoria.toUpperCase(),
                  style: AppTheme.fontEtiqueta.copyWith(
                    color: AppTheme.hboAccent,
                    fontSize: 12,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.titulo,
                  style: AppTheme.fontTitulo.copyWith(
                    fontSize: 42,
                    color: Colors.white,
                    height: 0.95,
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.8),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item.descripcion,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.fontCuerpo.copyWith(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    HboPrimaryButton(
                      label: 'Reproducir',
                      icon: Icons.play_arrow_rounded,
                      onPressed: () => widget.onPlay(item),
                    ),
                    const SizedBox(width: 10),
                    HboSecondaryButton(
                      label: 'Más info',
                      icon: Icons.info_outline_rounded,
                      onPressed: () => widget.onInfo(item),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: List.generate(widget.items.length, (i) {
                    final active = i == _index;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.only(right: 6),
                      width: active ? 20 : 8,
                      height: 3,
                      decoration: BoxDecoration(
                        color: active ? AppTheme.hboPurple : Colors.white30,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
