import 'package:flutter/material.dart';
import '../features/presentation/pages/home_page.dart';
import '../features/presentation/pages/add_password_page.dart';
import '../features/presentation/pages/login_page.dart'; // Nuevo import

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        // Cambiamos la ruta inicial al login
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case '/home':
        // La HomePage ahora será accesible con /home
        return MaterialPageRoute(builder: (_) => const HomePage());

      case '/add':
        return MaterialPageRoute(builder: (_) => const AddPasswordPage());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('Ruta no encontrada: ${settings.name}')),
          ),
        );
    }
  }
}
