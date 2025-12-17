import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/usuario.dart';

class AuthProvider with ChangeNotifier {
  Usuario? _usuarioAutenticado;

  Usuario? get usuario => _usuarioAutenticado;

  // Función para intentar loguearse
  Future<bool> login(String nombre, String password) async {
    try {
      final data = await DatabaseHelper().getUsuario(nombre, password);
      
      if (data != null) {
        _usuarioAutenticado = Usuario.fromMap(data);
        notifyListeners(); // Avisa a todas las pantallas que alguien entró
        return true;
      } else {
        return false; // Usuario o clave incorrectos
      }
    } catch (e) {
      print("Error en login: $e");
      return false;
    }
  }

  // Cerrar sesión
  void logout() {
    _usuarioAutenticado = null;
    notifyListeners();
  }
}