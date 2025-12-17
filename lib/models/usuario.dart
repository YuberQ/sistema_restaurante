class Usuario {
  int? id;
  String nombre;
  String password;
  String rol; // 'ADMIN' o 'MESERO'
  int activo; // 1 = Si, 0 = No

  Usuario({
    this.id,
    required this.nombre,
    required this.password,
    required this.rol,
    this.activo = 1,
  });

  // Convertir un Mapa de la Base de Datos a un Objeto Usuario
  factory Usuario.fromMap(Map<String, dynamic> json) => Usuario(
        id: json['id'],
        nombre: json['nombre'],
        password: json['password'],
        rol: json['rol'],
        activo: json['activo'],
      );

  // Convertir un Objeto Usuario a un Mapa para guardarlo en BD
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'password': password,
      'rol': rol,
      'activo': activo,
    };
  }
}