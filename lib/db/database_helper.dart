import 'dart:io';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path_provider/path_provider.dart';

class DatabaseHelper {
  // 1. Singleton: Asegura que solo haya UNA conexión abierta
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // 2. Inicialización
  Future<Database> _initDatabase() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    final Directory documentsDirectory = await getApplicationDocumentsDirectory();
    final String path = join(documentsDirectory.path, 'sistema_restaurante_pro.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
      onConfigure: _onConfigure, // Importante para las llaves foráneas
    );
  }

  // Activa las restricciones de llaves foráneas
  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  // 3. Creación de Tablas
  Future<void> _onCreate(Database db, int version) async {
    // Tabla USUARIOS
    await db.execute('''
      CREATE TABLE usuarios (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        password TEXT NOT NULL,
        rol TEXT NOT NULL, 
        activo INTEGER DEFAULT 1
      )
    ''');

    // Tabla TRABAJADORES
    await db.execute('''
      CREATE TABLE trabajadores (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        cargo TEXT NOT NULL,
        sueldo_diario REAL NOT NULL,
        activo INTEGER DEFAULT 1
      )
    ''');

    // Tabla CATEGORIAS
    await db.execute('''
      CREATE TABLE categorias (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        es_bebida INTEGER DEFAULT 0
      )
    ''');

    // Tabla PRODUCTOS
    await db.execute('''
      CREATE TABLE productos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        categoria_id INTEGER NOT NULL,
        nombre TEXT NOT NULL,
        precio REAL NOT NULL,
        imagen_path TEXT, 
        cocina_destino TEXT NOT NULL, 
        FOREIGN KEY (categoria_id) REFERENCES categorias (id) ON DELETE CASCADE
      )
    ''');

    // Tabla MESAS
    await db.execute('''
      CREATE TABLE mesas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        numero INTEGER NOT NULL,
        piso INTEGER NOT NULL,
        estado TEXT DEFAULT 'LIBRE',
        posicion_x REAL DEFAULT 0,
        posicion_y REAL DEFAULT 0
      )
    ''');

    // Tabla CAJA_SESION
    await db.execute('''
      CREATE TABLE caja_sesion (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        fecha_apertura TEXT NOT NULL,
        fecha_cierre TEXT,
        base_inicial REAL NOT NULL,
        total_ventas_sistema REAL DEFAULT 0,
        total_efectivo_real REAL DEFAULT 0,
        estado TEXT DEFAULT 'ABIERTA'
      )
    ''');

    // Tabla MOVIMIENTOS_CAJA
    await db.execute('''
      CREATE TABLE movimientos_caja (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        caja_id INTEGER NOT NULL,
        tipo TEXT NOT NULL,
        monto REAL NOT NULL,
        motivo TEXT NOT NULL,
        hora TEXT NOT NULL,
        FOREIGN KEY (caja_id) REFERENCES caja_sesion (id)
      )
    ''');

    // Tabla PEDIDOS
    await db.execute('''
      CREATE TABLE pedidos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        mesa_id INTEGER,
        caja_id INTEGER NOT NULL,
        mesero_id INTEGER NOT NULL,
        nombre_cliente TEXT,
        telefono_cliente TEXT,
        direccion_entrega TEXT,
        tipo_servicio TEXT NOT NULL,
        estado TEXT DEFAULT 'PENDIENTE',
        total REAL DEFAULT 0,
        fecha_hora TEXT NOT NULL,
        metodo_pago TEXT,
        FOREIGN KEY (caja_id) REFERENCES caja_sesion (id)
      )
    ''');

    // Tabla DETALLES_PEDIDO
    await db.execute('''
      CREATE TABLE detalles_pedido (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        pedido_id INTEGER NOT NULL,
        producto_id INTEGER NOT NULL,
        cantidad INTEGER NOT NULL,
        precio_unitario REAL NOT NULL,
        nota TEXT,
        estado TEXT DEFAULT 'EN_COLA',
        hora_pedido TEXT NOT NULL,
        motivo_cancelacion TEXT,
        usuario_cancelo_id INTEGER,
        FOREIGN KEY (pedido_id) REFERENCES pedidos (id) ON DELETE CASCADE,
        FOREIGN KEY (producto_id) REFERENCES productos (id)
      )
    ''');
    
    // Tabla INVENTARIO
    await db.execute('''
      CREATE TABLE inventario (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        producto_id INTEGER NOT NULL,
        cantidad_actual INTEGER DEFAULT 0,
        FOREIGN KEY (producto_id) REFERENCES productos (id)
      )
    ''');

    // --- DATOS SEMILLA ---
    await db.execute("INSERT INTO usuarios (nombre, password, rol) VALUES ('admin', '1234', 'ADMIN')");
    await db.execute("INSERT INTO mesas (numero, piso) VALUES (1, 1)");
    await db.execute("INSERT INTO mesas (numero, piso) VALUES (2, 1)");
    await db.execute("INSERT INTO mesas (numero, piso) VALUES (3, 2)");
  }

  // --- MÉTODOS DE CONSULTA (Agregado en el Paso 3) ---

  // Verificar Login: Busca si existe el usuario y contraseña
  Future<Map<String, dynamic>?> getUsuario(String nombre, String password) async {
    final db = await database;
    final res = await db.query(
      'usuarios',
      where: 'nombre = ? AND password = ? AND activo = 1',
      whereArgs: [nombre, password],
    );
    return res.isNotEmpty ? res.first : null;
  }
  // --- CRUD DE USUARIOS ---

  // 1. Obtener todos los usuarios
  Future<List<Map<String, dynamic>>> getUsuarios() async {
    final db = await database;
    return await db.query('usuarios');
  }

  // 2. Crear nuevo usuario
  Future<int> insertUsuario(Map<String, dynamic> row) async {
    final db = await database;
    return await db.insert('usuarios', row);
  }

  // 3. Eliminar usuario
  Future<int> deleteUsuario(int id) async {
    final db = await database;
    return await db.delete('usuarios', where: 'id = ?', whereArgs: [id]);
  }
}