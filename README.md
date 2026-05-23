# HBO Max Lab — Laboratorio Flutter

App de demostración inspirada en [HBO Max](https://www.max.com/) para presentar el laboratorio de Flutter.

## Conceptos implementados

| Concepto | Dónde verlo |
|----------|-------------|
| **ListView** | `home_screen.dart`, `detail_screen.dart`, `plans_screen.dart` |
| **ListTile** | `plans_screen.dart`, `detail_screen.dart`, `about_screen.dart` |
| **Listas y Mapas** | `content_data.dart`, `ContentItem.fromMap()` |
| **Rutas** | `main.dart` (`routes`, `pushNamed`) |
| **Tema global** | `theme/app_theme.dart` |
| **Cards** | `content_card.dart`, pantallas de planes y about |
| **3 tipos de letra** | Bebas Neue, Open Sans, Playfair Display (`google_fonts`) |
| **Imagen local** | `Image.asset` en `assets/images/` |
| **Imagen en nube** | `Image.network` (picsum.photos) |

## Ejecutar

```bash
cd Flutter10
flutter pub get
flutter run
```

## Estructura

```
lib/
  main.dart              # MaterialApp + rutas
  theme/app_theme.dart   # Tema global HBO Max
  data/content_data.dart # Listas y mapas de datos
  models/content_item.dart
  screens/               # Home, detalle, planes, laboratorio
  widgets/content_card.dart
assets/images/           # Posters y logo locales
```

## Nota

Los precios y nombres de planes son de referencia según la web oficial. Las imágenes de red usan URLs de demostración; los posters locales están en `assets/images/`.
