import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'login_screen.dart';
import 'usuarios_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtenemos el usuario logueado
    final authProvider = Provider.of<AuthProvider>(context);
    final usuario = authProvider.usuario;

    // Seguridad: Si por alguna razón no hay usuario, volver al login
    if (usuario == null) {
      return const LoginScreen();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Hola, ${usuario.nombre} (${usuario.rol})"),
        actions: [
          // Botón de Salir (Logout)
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () {
              authProvider.logout();
              Navigator.pushReplacement(
                context, 
                MaterialPageRoute(builder: (_) => const LoginScreen())
              );
            },
            tooltip: "Cerrar Sesión",
          )
        ],
      ),
      // El cuerpo cambia según el rol
      body: usuario.rol == 'ADMIN' 
          ? _buildAdminDashboard(context) 
          : _buildMeseroDashboard(context),
    );
  }

  // --- VISTA DEL ADMINISTRADOR ---
  Widget _buildAdminDashboard(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3, // 3 columnas
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 20,
      mainAxisSpacing: 20,
      children: [
        _CardMenu(
          icon: Icons.people, 
          label: "Usuarios y Roles", 
          color: Colors.blue,
          onTap: () {
            // Navegar a la pantalla de usuarios
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const UsuariosScreen()),
            );
          },
        ),
        _CardMenu(
          icon: Icons.badge, 
          label: "Trabajadores\n(Nómina)", 
          color: Colors.teal,
          onTap: () { print("Ir a Trabajadores"); },
        ),
        _CardMenu(
          icon: Icons.restaurant_menu, 
          label: "Gestionar Menú", 
          color: Colors.orange,
          onTap: () { print("Ir a Menú"); },
        ),
        _CardMenu(
          icon: Icons.inventory, 
          label: "Inventario Bebidas", 
          color: Colors.purple,
          onTap: () { print("Ir a Inventario"); },
        ),
        _CardMenu(
          icon: Icons.print, 
          label: "Impresoras", 
          color: Colors.grey,
          onTap: () { print("Ir a Impresoras"); },
        ),
        _CardMenu(
          icon: Icons.bar_chart, 
          label: "Reportes y Cierre", 
          color: Colors.redAccent,
          onTap: () { print("Ir a Reportes"); },
        ),
      ],
    );
  }

  // --- VISTA DEL MESERO ---
  Widget _buildMeseroDashboard(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2, // Botones más grandes para pantalla táctil
      padding: const EdgeInsets.all(30),
      crossAxisSpacing: 30,
      mainAxisSpacing: 30,
      children: [
        _CardMenu(
          icon: Icons.point_of_sale, 
          label: "Caja y Turno", 
          color: Colors.green,
          onTap: () { print("Ir a Caja"); },
        ),
        _CardMenu(
          icon: Icons.table_restaurant, 
          label: "Mapa de Mesas", 
          color: Colors.orangeAccent,
          onTap: () { print("Ir a Mesas"); },
        ),
        _CardMenu(
          icon: Icons.delivery_dining, 
          label: "Domicilios", 
          color: Colors.blueAccent,
          onTap: () { print("Ir a Domicilios"); },
        ),
        _CardMenu(
          icon: Icons.fastfood, 
          label: "Venta Rápida\n(Mostrador)", 
          color: Colors.indigo,
          onTap: () { print("Ir a Mostrador"); },
        ),
      ],
    );
  }
}

// Widget auxiliar para las tarjetas bonitas
class _CardMenu extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _CardMenu({
    required this.icon, 
    required this.label, 
    required this.color, 
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 60, color: color),
            const SizedBox(height: 15),
            Text(
              label, 
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18, 
                fontWeight: FontWeight.bold,
                color: Colors.grey[800]
              ),
            ),
          ],
        ),
      ),
    );
  }
}