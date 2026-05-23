import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.titulo,
    this.subtitulo,
  });

  final String titulo;
  final String? subtitulo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (subtitulo != null) ...[
            Text(
              subtitulo!,
              style: AppTheme.fontEtiqueta.copyWith(
                color: AppTheme.hboAccent,
                fontSize: 14,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Text(
              titulo,
              style: AppTheme.fontTitulo.copyWith(
                fontSize: 22,
                color: Colors.white,
                letterSpacing: 0.8,
              ),
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.white.withValues(alpha: 0.4), size: 22),
        ],
      ),
    );
  }
}
