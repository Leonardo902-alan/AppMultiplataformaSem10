/// Modelo de contenido construido desde un [Map]
class ContentItem {
  const ContentItem({
    required this.id,
    required this.titulo,
    required this.categoria,
    required this.descripcion,
    required this.imagenUrl,
    this.imagenLocal,
    required this.planRequerido,
    required this.esDestacado,
  });

  final String id;
  final String titulo;
  final String categoria;
  final String descripcion;
  final String? imagenUrl;
  final String? imagenLocal;
  final String planRequerido;
  final bool esDestacado;

  bool get usaImagenLocal => imagenLocal != null && imagenLocal!.isNotEmpty;

  factory ContentItem.fromMap(Map<String, dynamic> map) {
    return ContentItem(
      id: map['id'] as String,
      titulo: map['titulo'] as String,
      categoria: map['categoria'] as String,
      descripcion: map['descripcion'] as String,
      imagenUrl: map['imagenUrl'] as String?,
      imagenLocal: map['imagenLocal'] as String?,
      planRequerido: map['planRequerido'] as String,
      esDestacado: map['esDestacado'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'titulo': titulo,
        'categoria': categoria,
        'descripcion': descripcion,
        'imagenUrl': imagenUrl,
        'imagenLocal': imagenLocal,
        'planRequerido': planRequerido,
        'esDestacado': esDestacado,
      };
}
