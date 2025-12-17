class CajaSesion {
  int? id;
  String fechaApertura;
  String? fechaCierre;
  double baseInicial;
  double totalVentasSistema;
  double totalEfectivoReal;
  String estado; // 'ABIERTA', 'CERRADA'

  CajaSesion({
    this.id,
    required this.fechaApertura,
    this.fechaCierre,
    required this.baseInicial,
    this.totalVentasSistema = 0.0,
    this.totalEfectivoReal = 0.0,
    this.estado = 'ABIERTA',
  });

  factory CajaSesion.fromMap(Map<String, dynamic> json) => CajaSesion(
        id: json['id'],
        fechaApertura: json['fecha_apertura'],
        fechaCierre: json['fecha_cierre'],
        baseInicial: json['base_inicial'],
        totalVentasSistema: json['total_ventas_sistema'],
        totalEfectivoReal: json['total_efectivo_real'],
        estado: json['estado'],
      );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fecha_apertura': fechaApertura,
      'fecha_cierre': fechaCierre,
      'base_inicial': baseInicial,
      'total_ventas_sistema': totalVentasSistema,
      'total_efectivo_real': totalEfectivoReal,
      'estado': estado,
    };
  }
}

class MovimientoCaja {
  int? id;
  int cajaId;
  String tipo; // 'ENTRADA', 'SALIDA'
  double monto;
  String motivo;
  String hora;

  MovimientoCaja({
    this.id,
    required this.cajaId,
    required this.tipo,
    required this.monto,
    required this.motivo,
    required this.hora,
  });

  factory MovimientoCaja.fromMap(Map<String, dynamic> json) => MovimientoCaja(
        id: json['id'],
        cajaId: json['caja_id'],
        tipo: json['tipo'],
        monto: json['monto'],
        motivo: json['motivo'],
        hora: json['hora'],
      );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'caja_id': cajaId,
      'tipo': tipo,
      'monto': monto,
      'motivo': motivo,
      'hora': hora,
    };
  }
}