class Pedido {
  int? id;
  int? mesaId;
  int cajaId;
  int meseroId;
  String? nombreCliente;
  String? telefonoCliente;
  String? direccionEntrega;
  String tipoServicio; // 'MESA', 'LLEVAR', 'DOMICILIO'
  String estado; // 'PENDIENTE', 'PAGADO', 'ANULADO'
  double total;
  String fechaHora;
  String? metodoPago;

  Pedido({
    this.id,
    this.mesaId,
    required this.cajaId,
    required this.meseroId,
    this.nombreCliente,
    this.telefonoCliente,
    this.direccionEntrega,
    required this.tipoServicio,
    this.estado = 'PENDIENTE',
    this.total = 0.0,
    required this.fechaHora,
    this.metodoPago,
  });

  factory Pedido.fromMap(Map<String, dynamic> json) => Pedido(
        id: json['id'],
        mesaId: json['mesa_id'],
        cajaId: json['caja_id'],
        meseroId: json['mesero_id'],
        nombreCliente: json['nombre_cliente'],
        telefonoCliente: json['telefono_cliente'],
        direccionEntrega: json['direccion_entrega'],
        tipoServicio: json['tipo_servicio'],
        estado: json['estado'],
        total: json['total'],
        fechaHora: json['fecha_hora'],
        metodoPago: json['metodo_pago'],
      );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'mesa_id': mesaId,
      'caja_id': cajaId,
      'mesero_id': meseroId,
      'nombre_cliente': nombreCliente,
      'telefono_cliente': telefonoCliente,
      'direccion_entrega': direccionEntrega,
      'tipo_servicio': tipoServicio,
      'estado': estado,
      'total': total,
      'fecha_hora': fechaHora,
      'metodo_pago': metodoPago,
    };
  }
}

class DetallePedido {
  int? id;
  int pedidoId;
  int productoId;
  int cantidad;
  double precioUnitario;
  String? nota;
  String estado; // 'EN_COLA', 'COCINANDO', 'ENTREGADO', 'CANCELADO'
  String horaPedido;
  String? motivoCancelacion;
  int? usuarioCanceloId;

  DetallePedido({
    this.id,
    required this.pedidoId,
    required this.productoId,
    required this.cantidad,
    required this.precioUnitario,
    this.nota,
    this.estado = 'EN_COLA',
    required this.horaPedido,
    this.motivoCancelacion,
    this.usuarioCanceloId,
  });

  factory DetallePedido.fromMap(Map<String, dynamic> json) => DetallePedido(
        id: json['id'],
        pedidoId: json['pedido_id'],
        productoId: json['producto_id'],
        cantidad: json['cantidad'],
        precioUnitario: json['precio_unitario'],
        nota: json['nota'],
        estado: json['estado'],
        horaPedido: json['hora_pedido'],
        motivoCancelacion: json['motivo_cancelacion'],
        usuarioCanceloId: json['usuario_cancelo_id'],
      );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'pedido_id': pedidoId,
      'producto_id': productoId,
      'cantidad': cantidad,
      'precio_unitario': precioUnitario,
      'nota': nota,
      'estado': estado,
      'hora_pedido': horaPedido,
      'motivo_cancelacion': motivoCancelacion,
      'usuario_cancelo_id': usuarioCanceloId,
    };
  }
}
