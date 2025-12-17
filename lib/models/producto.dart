class Categoria {
  int? id;
  String nombre;
  int esBebida; // 1 = Si, 0 = No

  Categoria({this.id, required this.nombre, this.esBebida = 0});

  factory Categoria.fromMap(Map<String, dynamic> json) => Categoria(
        id: json['id'],
        nombre: json['nombre'],
        esBebida: json['es_bebida'],
      );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'es_bebida': esBebida,
    };
  }
}

class Producto {
  int? id;
  int categoriaId;
  String nombre;
  double precio;
  String? imagenPath;
  String cocinaDestino; // 'COCINA', 'HELADERIA', 'BAR'

  Producto({
    this.id,
    required this.categoriaId,
    required this.nombre,
    required this.precio,
    this.imagenPath,
    required this.cocinaDestino,
  });

  factory Producto.fromMap(Map<String, dynamic> json) => Producto(
        id: json['id'],
        categoriaId: json['categoria_id'],
        nombre: json['nombre'],
        precio: json['precio'],
        imagenPath: json['imagen_path'],
        cocinaDestino: json['cocina_destino'],
      );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'categoria_id': categoriaId,
      'nombre': nombre,
      'precio': precio,
      'imagen_path': imagenPath,
      'cocina_destino': cocinaDestino,
    };
  }
}