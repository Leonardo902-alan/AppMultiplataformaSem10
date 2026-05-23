import '../models/content_item.dart';

/// Datos del catálogo usando [List] de [Map]
class ContentData {
  ContentData._();

  static const List<Map<String, dynamic>> _rawCatalogo = [
    {
      'id': '1',
      'titulo': 'Game of Thrones',
      'categoria': 'Serie aclamada',
      'descripcion':
          'Épica de fantasía en Westeros. Disponible en HBO Max según tu plan.',
      'imagenUrl':
          'https://picsum.photos/seed/got/400/600',
      'imagenLocal': 'assets/images/poster_local_1.jpg',
      'planRequerido': 'Standard',
      'esDestacado': true,
    },
    {
      'id': '2',
      'titulo': 'House of the Dragon',
      'categoria': 'Serie aclamada',
      'descripcion': 'Precuela de Game of Thrones. Streaming en HBO Max.',
      'imagenUrl':
          'https://picsum.photos/seed/hotd/400/600',
      'imagenLocal': null,
      'planRequerido': 'Premium',
      'esDestacado': true,
    },
    {
      'id': '3',
      'titulo': 'The Sopranos',
      'categoria': 'Serie aclamada',
      'descripcion': 'Clásico de HBO. Una de las series más premiadas.',
      'imagenUrl':
          'https://picsum.photos/seed/sopranos/400/600',
      'imagenLocal': 'assets/images/poster_local_2.jpg',
      'planRequerido': 'Basic With Ads',
      'esDestacado': false,
    },
    {
      'id': '4',
      'titulo': 'Sinners',
      'categoria': 'Película Hit',
      'descripcion': 'Película destacada en la sección Movies de Max.',
      'imagenUrl':
          'https://picsum.photos/seed/sinners/400/600',
      'imagenLocal': null,
      'planRequerido': 'Standard',
      'esDestacado': true,
    },
    {
      'id': '5',
      'titulo': 'Euphoria',
      'categoria': 'Serie original',
      'descripcion': 'Drama adolescente. Contenido exclusivo HBO.',
      'imagenUrl':
          'https://picsum.photos/seed/euphoria/400/600',
      'imagenLocal': null,
      'planRequerido': 'Premium',
      'esDestacado': false,
    },
    {
      'id': '6',
      'titulo': 'Hacks',
      'categoria': 'Comedia',
      'descripcion': 'Comedia premiada. Novedades en See What\'s New.',
      'imagenUrl':
          'https://picsum.photos/seed/hacks/400/600',
      'imagenLocal': null,
      'planRequerido': 'Standard',
      'esDestacado': false,
    },
  ];

  static List<ContentItem> get catalogo =>
      _rawCatalogo.map(ContentItem.fromMap).toList();

  static List<ContentItem> get destacados =>
      catalogo.where((c) => c.esDestacado).toList();

  static List<ContentItem> porCategoria(String categoria) =>
      catalogo.where((c) => c.categoria == categoria).toList();

  static List<ContentItem> get seriesAclamadas => porCategoria('Serie aclamada');

  static List<ContentItem> get peliculasHit => porCategoria('Película Hit');

  static List<ContentItem> get novedades =>
      catalogo.where((c) => !c.esDestacado).toList();

  /// Planes HBO Max (referencia: https://www.max.com/)
  static const List<Map<String, String>> planes = [
    {
      'nombre': 'Basic With Ads',
      'precio': '\$10.99/mes',
      'detalle': '2 dispositivos · Full HD · Deportes en vivo',
    },
    {
      'nombre': 'Standard',
      'precio': '\$18.49/mes',
      'detalle': '30 descargas · Full HD · NHL y MLB',
    },
    {
      'nombre': 'Premium',
      'precio': '\$22.99/mes',
      'detalle': '4 dispositivos · 4K UHD · 100 descargas',
    },
    {
      'nombre': 'Bundle Disney+, Hulu, HBO Max',
      'precio': '\$19.99/mes',
      'detalle': 'Tres apps · Ahorro \$14.98/mes',
    },
  ];

  static const Map<String, String> infoApp = {
    'nombre': 'HBO Max Lab',
    'referencia': 'https://www.max.com/',
    'descripcion':
        'Laboratorio Flutter: ListView, ListTile, Mapas, Rutas, Cards y Tema Global.',
  };
}
