import 'package:flutter/material.dart';

import '../data/content_data.dart';
import '../theme/app_theme.dart';
import '../widgets/hbo_logo.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const String routeName = '/about';

  static const List<Map<String, String>> _conceptos = [
    {'nombre': 'ListView', 'uso': 'Filas horizontales, catálogo y planes'},
    {'nombre': 'ListTile', 'uso': 'Detalle y enlaces oficiales'},
    {'nombre': 'Listas y Mapas', 'uso': 'ContentData · ContentItem.fromMap'},
    {'nombre': 'Rutas', 'uso': 'Navigator.pushNamed entre pantallas'},
    {'nombre': 'Tema Global', 'uso': 'AppTheme · colores HBO Max'},
    {'nombre': 'Cards', 'uso': 'Pósters, planes y conceptos'},
    {'nombre': '3 tipos de letra', 'uso': 'Bebas Neue · Open Sans · Playfair'},
    {'nombre': 'Imágenes', 'uso': 'Image.asset local · Image.network nube'},
  ];

  @override
  Widget build(BuildContext context) {
    final info = ContentData.infoApp;

    return Scaffold(
      backgroundColor: AppTheme.hboBlack,
      appBar: AppBar(
        title: Text('Laboratorio', style: AppTheme.fontTitulo.copyWith(fontSize: 22)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: AppTheme.purpleGradient,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HboLogo(size: 36),
                const SizedBox(height: 16),
                Text(info['nombre']!, style: AppTheme.fontTitulo.copyWith(fontSize: 28)),
                const SizedBox(height: 8),
                Text(
                  info['descripcion']!,
                  style: AppTheme.fontCuerpo.copyWith(color: Colors.white.withValues(alpha: 0.9)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text('Conceptos', style: AppTheme.fontTitulo.copyWith(fontSize: 22)),
          const SizedBox(height: 12),
          ..._conceptos.map(
            (c) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: AppTheme.glassCard,
              child: ListTile(
                leading: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppTheme.hboPurple.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(Icons.check, color: AppTheme.hboPurple, size: 18),
                ),
                title: Text(c['nombre']!, style: AppTheme.fontTitulo.copyWith(fontSize: 17)),
                subtitle: Text(
                  c['uso']!,
                  style: AppTheme.fontCuerpo.copyWith(fontSize: 11, color: AppTheme.hboMuted),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SelectableText(
            info['referencia']!,
            style: AppTheme.fontEtiqueta.copyWith(color: AppTheme.hboAccent, fontStyle: FontStyle.normal),
          ),
        ],
      ),
    );
  }
}
