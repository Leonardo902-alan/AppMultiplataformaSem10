import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/content_data.dart';
import '../theme/app_theme.dart';
import '../widgets/hbo_buttons.dart';
import '../widgets/hbo_logo.dart';

class PlansScreen extends StatelessWidget {
  const PlansScreen({super.key});

  static const String routeName = '/plans';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.hboBlack,
      appBar: AppBar(
        title: const HboLogo(size: 24),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(
            'Find Your Perfect Plan',
            style: AppTheme.fontTitulo.copyWith(fontSize: 32, height: 1),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Precios de referencia · max.com',
            textAlign: TextAlign.center,
            style: AppTheme.fontCuerpo.copyWith(color: AppTheme.hboMuted),
          ),
          const SizedBox(height: 28),
          ...ContentData.planes.asMap().entries.map((e) {
            return _PlanCard(
              plan: e.value,
              popular: e.key == 1,
              onSelect: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Plan ${e.value['nombre']} seleccionado')),
                );
              },
            );
          }),
          const SizedBox(height: 16),
          ListTile(
            tileColor: AppTheme.hboCard,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            leading: const Icon(Icons.language, color: AppTheme.hboAccent),
            title: Text('Sitio oficial', style: AppTheme.fontCuerpo.copyWith(fontWeight: FontWeight.w600)),
            subtitle: Text(
              ContentData.infoApp['referencia']!,
              style: AppTheme.fontCuerpo.copyWith(fontSize: 11, color: AppTheme.hboMuted),
            ),
            trailing: const Icon(Icons.copy, size: 18),
            onTap: () {
              Clipboard.setData(ClipboardData(text: ContentData.infoApp['referencia']!));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Enlace max.com copiado')),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.plan,
    required this.popular,
    required this.onSelect,
  });

  final Map<String, String> plan;
  final bool popular;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: popular
            ? Border.all(color: AppTheme.hboPurple, width: 2)
            : Border.all(color: Colors.white.withValues(alpha: 0.08)),
        color: AppTheme.hboCard,
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (popular)
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    gradient: AppTheme.purpleGradient,
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text(
                    'RECOMENDADO',
                    style: AppTheme.fontCuerpo.copyWith(fontSize: 10, fontWeight: FontWeight.w800),
                  ),
                ),
              ),
            Text(plan['nombre']!, style: AppTheme.fontTitulo.copyWith(fontSize: 24)),
            const SizedBox(height: 12),
            ...plan['detalle']!.split(' · ').map(
                  (line) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: [
                        const Icon(Icons.check, size: 16, color: AppTheme.hboPurple),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(line, style: AppTheme.fontCuerpo.copyWith(fontSize: 12, color: AppTheme.hboMuted)),
                        ),
                      ],
                    ),
                  ),
                ),
            const SizedBox(height: 16),
            Text(
              plan['precio']!,
              style: AppTheme.fontTitulo.copyWith(fontSize: 32, color: Colors.white),
            ),
            const SizedBox(height: 16),
            HboPrimaryButton(label: 'Select Plan', expand: true, onPressed: onSelect),
          ],
        ),
      ),
    );
  }
}
