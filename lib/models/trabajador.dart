class Trabajador {
  int? id;
  String nombre;
  String cargo;
  double sueldoDiario;
  int activo;

  Trabajador({
    this.id,
    required this.nombre,
    required this.cargo,
    required this.sueldoDiario,
    this.activo = 1,
  });

  factory Trabajador.fromMap(Map<String, dynamic> json) => Trabajador(
        id: json['id'],
        nombre: json['nombre'],
        cargo: json['cargo'],
        sueldoDiario: json['sueldo_diario'], // Ojo: en BD es con guion bajo
        activo: json['activo'],
      );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'cargo': cargo,
      'sueldo_diario': sueldoDiario,
      'activo': activo,
    };
  }
}