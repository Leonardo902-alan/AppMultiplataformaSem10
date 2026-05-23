import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/content_data.dart';
import '../models/content_item.dart';
import '../theme/app_theme.dart';
import '../widgets/content_card.dart';
import '../widgets/content_row.dart';
import '../widgets/featured_hero.dart';
import '../widgets/hbo_buttons.dart';
import '../widgets/hbo_logo.dart';
import 'about_screen.dart';
import 'plans_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  void _openDetail(ContentItem item) {
    Navigator.pushNamed(context, '/detail', arguments: item.toMap());
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppTheme.hboBlack,
        extendBodyBehindAppBar: true,
        body: _navIndex == 0 ? _buildHome() : _buildPlansTab(),
        bottomNavigationBar: _buildBottomNav(),
      ),
    );
  }

  Widget _buildHome() {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: AppTheme.hboBlack.withValues(alpha: 0.9),
          surfaceTintColor: Colors.transparent,
          title: const HboLogo(size: 26),
          actions: [
            TextButton(
              onPressed: () {},
              child: Text(
                'Sign In',
                style: AppTheme.fontCuerpo.copyWith(fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: TextButton(
                onPressed: () => Navigator.pushNamed(context, PlansScreen.routeName),
                style: TextButton.styleFrom(
                  backgroundColor: AppTheme.hboPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                ),
                child: Text(
                  'Sign Up',
                  style: AppTheme.fontCuerpo.copyWith(fontSize: 12, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
        SliverToBoxAdapter(
          child: FeaturedHero(
            items: ContentData.destacados,
            onPlay: _openDetail,
            onInfo: _openDetail,
          ),
        ),
        SliverToBoxAdapter(child: _CategoryChips()),
        SliverToBoxAdapter(
          child: ContentRow(
            titulo: 'Series',
            subtitulo: 'Acclaimed',
            items: ContentData.seriesAclamadas,
            onItemTap: _openDetail,
          ),
        ),
        SliverToBoxAdapter(
          child: ContentRow(
            titulo: 'Movies',
            subtitulo: 'Hit',
            items: ContentData.peliculasHit,
            onItemTap: _openDetail,
          ),
        ),
        SliverToBoxAdapter(
          child: ContentRow(
            titulo: 'Novedades',
            subtitulo: "See What's New",
            items: ContentData.novedades,
            onItemTap: _openDetail,
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: _PlansBanner(),
          ),
        ),
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 28, 16, 8),
            child: _ListSectionHeader(),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final item = ContentData.catalogo[index];
              return ContentCard(item: item, onTap: () => _openDetail(item));
            },
            childCount: ContentData.catalogo.length,
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }

  Widget _buildPlansTab() {
    return ListView(
      padding: const EdgeInsets.only(top: 56),
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HboLogo(size: 32),
              const SizedBox(height: 12),
              Text(
                'Find Your Perfect Plan',
                style: AppTheme.fontTitulo.copyWith(fontSize: 30),
              ),
              const SizedBox(height: 8),
              Text(
                'Elige un plan HBO Max o bundle para empezar a ver contenido.',
                style: AppTheme.fontCuerpo.copyWith(color: AppTheme.hboMuted),
              ),
            ],
          ),
        ),
        ...ContentData.planes.asMap().entries.map((e) {
          return _PlanPreviewCard(
            plan: e.value,
            destacado: e.key == 1,
            onTap: () => Navigator.pushNamed(context, PlansScreen.routeName),
          );
        }),
      ],
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.hboBlack,
        border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.06))),
      ),
      child: NavigationBar(
        backgroundColor: Colors.transparent,
        indicatorColor: AppTheme.hboPurple.withValues(alpha: 0.25),
        selectedIndex: _navIndex,
        height: 64,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: (i) {
          if (i == 2) {
            Navigator.pushNamed(context, AboutScreen.routeName);
            return;
          }
          setState(() => _navIndex = i);
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined, color: Colors.white.withValues(alpha: 0.5)),
            selectedIcon: const Icon(Icons.home_rounded, color: AppTheme.hboPurple),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.subscriptions_outlined, color: Colors.white.withValues(alpha: 0.5)),
            selectedIcon: const Icon(Icons.subscriptions, color: AppTheme.hboPurple),
            label: 'Planes',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined, color: Colors.white.withValues(alpha: 0.5)),
            selectedIcon: const Icon(Icons.menu_book_rounded, color: AppTheme.hboPurple),
            label: 'Lab',
          ),
        ],
      ),
    );
  }
}

class _CategoryChips extends StatelessWidget {
  static const _cats = ['Series', 'Películas', 'Deportes', 'Originals', 'Familia'];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        itemCount: _cats.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final selected = i == 0;
          return FilterChip(
            label: Text(_cats[i], style: AppTheme.fontCuerpo.copyWith(fontSize: 12)),
            selected: selected,
            onSelected: (_) {},
            showCheckmark: false,
            backgroundColor: AppTheme.hboCard,
            selectedColor: AppTheme.hboPurple,
            labelStyle: TextStyle(
              color: selected ? Colors.white : AppTheme.hboMuted,
              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            ),
            side: BorderSide(
              color: selected ? AppTheme.hboPurple : Colors.white.withValues(alpha: 0.1),
            ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          );
        },
      ),
    );
  }
}

class _PlansBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: AppTheme.purpleGradient,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Disney+, Hulu, HBO Max Bundle',
            style: AppTheme.fontTitulo.copyWith(fontSize: 24, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            'Desde \$19.99/mes · Ahorra \$14.98',
            style: AppTheme.fontCuerpo.copyWith(color: Colors.white.withValues(alpha: 0.9)),
          ),
          const SizedBox(height: 14),
          HboSecondaryButton(
            label: 'Get the Bundle',
            onPressed: () => Navigator.pushNamed(context, PlansScreen.routeName),
          ),
        ],
      ),
    );
  }
}

class _ListSectionHeader extends StatelessWidget {
  const _ListSectionHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Catálogo completo',
          style: AppTheme.fontTitulo.copyWith(fontSize: 22),
        ),
        Text(
          'ListView + Cards (laboratorio)',
          style: AppTheme.fontCuerpo.copyWith(fontSize: 12, color: AppTheme.hboMuted),
        ),
      ],
    );
  }
}

class _PlanPreviewCard extends StatelessWidget {
  const _PlanPreviewCard({
    required this.plan,
    required this.destacado,
    required this.onTap,
  });

  final Map<String, String> plan;
  final bool destacado;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Ink(
            decoration: BoxDecoration(
              color: AppTheme.hboCard,
              borderRadius: BorderRadius.circular(8),
              border: destacado
                  ? Border.all(color: AppTheme.hboPurple, width: 2)
                  : Border.all(color: Colors.white.withValues(alpha: 0.06)),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (destacado)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: AppTheme.hboPurple,
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      'MÁS POPULAR',
                      style: AppTheme.fontCuerpo.copyWith(fontSize: 10, fontWeight: FontWeight.w700),
                    ),
                  ),
                Text(plan['nombre']!, style: AppTheme.fontTitulo.copyWith(fontSize: 22)),
                const SizedBox(height: 8),
                Text(plan['detalle']!, style: AppTheme.fontCuerpo.copyWith(color: AppTheme.hboMuted, fontSize: 12)),
                const SizedBox(height: 12),
                Text(
                  plan['precio']!,
                  style: AppTheme.fontTitulo.copyWith(fontSize: 28, color: AppTheme.hboAccent),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
