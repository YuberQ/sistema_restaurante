import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/usuario.dart';

class UsuariosScreen extends StatefulWidget {
  const UsuariosScreen({super.key});

  @override
  State<UsuariosScreen> createState() => _UsuariosScreenState();
}

class _UsuariosScreenState extends State<UsuariosScreen> {
  List<Usuario> _listaUsuarios = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _cargarUsuarios(); // Cargar datos al entrar
  }

  // Leer base de datos
  Future<void> _cargarUsuarios() async {
    final data = await DatabaseHelper().getUsuarios();
    setState(() {
      _listaUsuarios = data.map((e) => Usuario.fromMap(e)).toList();
      _isLoading = false;
    });
  }

  // Agregar usuario
  Future<void> _agregarUsuario(Usuario nuevoUser) async {
    await DatabaseHelper().insertUsuario(nuevoUser.toMap());
    _cargarUsuarios(); // Recargar lista
  }

  // Eliminar usuario
  Future<void> _eliminarUsuario(int id) async {
    await DatabaseHelper().deleteUsuario(id);
    _cargarUsuarios(); // Recargar lista
  }

  // Mostrar formulario flotante
  void _mostrarDialogoAgregar() {
    final nombreController = TextEditingController();
    final passController = TextEditingController();
    String rolSeleccionado = 'MESERO'; // Valor por defecto

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Nuevo Usuario"),
          content: StatefulBuilder(
            builder: (context, setStateDialog) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nombreController,
                    decoration: const InputDecoration(labelText: "Nombre Usuario"),
                  ),
                  TextField(
                    controller: passController,
                    decoration: const InputDecoration(labelText: "Contraseña"),
                  ),
                  const SizedBox(height: 15),
                  DropdownButton<String>(
                    value: rolSeleccionado,
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(value: 'MESERO', child: Text("Mesero")),
                      DropdownMenuItem(value: 'ADMIN', child: Text("Administrador")),
                    ],
                    onChanged: (val) {
                      if (val != null) {
                        setStateDialog(() => rolSeleccionado = val);
                      }
                    },
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: () {
                if (nombreController.text.isNotEmpty && passController.text.isNotEmpty) {
                  // Crear objeto y guardar
                  final nuevo = Usuario(
                    nombre: nombreController.text.trim(),
                    password: passController.text.trim(),
                    rol: rolSeleccionado,
                  );
                  _agregarUsuario(nuevo);
                  Navigator.pop(context); // Cerrar dialogo
                }
              },
              child: const Text("Guardar"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gestión de Usuarios")),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _listaUsuarios.length,
              itemBuilder: (context, index) {
                final user = _listaUsuarios[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: user.rol == 'ADMIN' ? Colors.orange : Colors.blue,
                      child: Icon(
                        user.rol == 'ADMIN' ? Icons.security : Icons.person,
                        color: Colors.white,
                      ),
                    ),
                    title: Text(user.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("Rol: ${user.rol} | Clave: ${user.password}"),
                    trailing: user.nombre == 'admin' 
                        ? null // No dejar borrar al admin principal
                        : IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              // Confirmar antes de borrar
                              showDialog(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text("¿Eliminar?"),
                                  content: Text("Se borrará a ${user.nombre}"),
                                  actions: [
                                    TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("No")),
                                    TextButton(onPressed: () {
                                      _eliminarUsuario(user.id!);
                                      Navigator.pop(ctx);
                                    }, child: const Text("Sí, Borrar")),
                                  ],
                                )
                              );
                            },
                          ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _mostrarDialogoAgregar,
        child: const Icon(Icons.add),
      ),
    );
  }
}
