import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/content_item.dart';
import '../theme/app_theme.dart';
import '../widgets/hbo_buttons.dart';
import '../widgets/poster_image.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  static const String routeName = '/detail';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments;
    if (args is! Map<String, dynamic>) {
      return const Scaffold(body: Center(child: Text('No se recibieron datos')));
    }

    final item = ContentItem.fromMap(args);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppTheme.hboBlack,
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 320,
              pinned: true,
              backgroundColor: AppTheme.hboBlack,
              leading: IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.arrow_back, size: 20),
                ),
                onPressed: () => Navigator.pop(context),
              ),
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    PosterImage(item: item),
                    const DecoratedBox(decoration: BoxDecoration(gradient: AppTheme.heroGradient)),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.categoria.toUpperCase(),
                      style: AppTheme.fontEtiqueta.copyWith(
                        color: AppTheme.hboAccent,
                        fontSize: 13,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.titulo,
                      style: AppTheme.fontTitulo.copyWith(fontSize: 40, height: 1),
                    ),
                    const SizedBox(height: 12),
                    Text(item.descripcion, style: AppTheme.fontCuerpo.copyWith(color: AppTheme.hboMuted)),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: HboPrimaryButton(
                            label: 'Reproducir',
                            icon: Icons.play_arrow_rounded,
                            expand: true,
                            onPressed: () {},
                          ),
                        ),
                        const SizedBox(width: 10),
                        HboSecondaryButton(
                          label: 'Mi lista',
                          icon: Icons.add,
                          onPressed: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    Text('Detalles', style: AppTheme.fontTitulo.copyWith(fontSize: 20)),
                    const SizedBox(height: 12),
                    _DetailTile(
                      icon: Icons.workspace_premium_outlined,
                      titulo: 'Plan recomendado',
                      valor: item.planRequerido,
                    ),
                    _DetailTile(
                      icon: item.usaImagenLocal ? Icons.sd_storage_outlined : Icons.cloud_outlined,
                      titulo: 'Imagen',
                      valor: item.usaImagenLocal
                          ? 'Asset local · ${item.imagenLocal}'
                          : 'Red · streaming',
                    ),
                    _DetailTile(
                      icon: Icons.high_quality_outlined,
                      titulo: 'Calidad',
                      valor: item.planRequerido == 'Premium' ? '4K UHD · Dolby Atmos' : 'Full HD 1080p',
                    ),
                    const SizedBox(height: 24),
                    HboSecondaryButton(
                      label: 'Volver al inicio',
                      icon: Icons.arrow_back_rounded,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailTile extends StatelessWidget {
  const _DetailTile({
    required this.icon,
    required this.titulo,
    required this.valor,
  });

  final IconData icon;
  final String titulo;
  final String valor;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: AppTheme.glassCard,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.hboPurple.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, color: AppTheme.hboPurple, size: 20),
        ),
        title: Text(
          titulo,
          style: AppTheme.fontCuerpo.copyWith(fontWeight: FontWeight.w600, fontSize: 13),
        ),
        subtitle: Text(valor, style: AppTheme.fontCuerpo.copyWith(fontSize: 11, color: AppTheme.hboMuted)),
      ),
    );
  }
}
