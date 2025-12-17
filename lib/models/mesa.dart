class Mesa {
  int? id;
  int numero;
  int piso; // 1 o 2
  String estado; // 'LIBRE', 'OCUPADA'
  double posicionX;
  double posicionY;

  Mesa({
    this.id,
    required this.numero,
    required this.piso,
    this.estado = 'LIBRE',
    this.posicionX = 0,
    this.posicionY = 0,
  });

  factory Mesa.fromMap(Map<String, dynamic> json) => Mesa(
        id: json['id'],
        numero: json['numero'],
        piso: json['piso'],
        estado: json['estado'],
        posicionX: json['posicion_x'],
        posicionY: json['posicion_y'],
      );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'numero': numero,
      'piso': piso,
      'estado': estado,
      'posicion_x': posicionX,
      'posicion_y': posicionY,
    };
  }
}
