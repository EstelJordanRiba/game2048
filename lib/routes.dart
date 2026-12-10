import 'package:flutter/material.dart';

import 'screens/detail_screen.dart';
import 'screens/game_screen.dart';
import 'screens/login_screen.dart';
import 'screens/main_shell.dart';

/// Argumentos de la ruta del juego.
class JuegoArgs {
  // true = cargar la partida guardada, false = partida nueva
  final bool continuar;
  const JuegoArgs({this.continuar = false});
}

/// Sistema de rutas centralizado: todas las rutas de la app están aquí
/// (rutas con nombre + onGenerateRoute). Ninguna pantalla crea
/// MaterialPageRoute por su cuenta.
class Rutas {
  Rutas._();

  // Nombres de las rutas
  static const String login = '/';
  static const String principal = '/principal';
  static const String juego = '/juego';
  static const String detalle = '/detalle';

  // Se llama cada vez que hacemos Navigator.pushNamed
  static Route<dynamic> generar(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const LoginScreen(),
        );
      case principal:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const MainShell(),
        );
      case juego:
        // por si alguien navega sin pasar argumentos
        final args = settings.arguments is JuegoArgs
            ? settings.arguments as JuegoArgs
            : const JuegoArgs();
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => GameScreen(continuar: args.continuar),
        );
      case detalle:
        // Solo se pasa el id: la pantalla de detalle consulta la BD.
        final id = settings.arguments as int;
        return MaterialPageRoute<bool>(
          settings: settings,
          builder: (_) => DetailScreen(partidaId: id),
        );
      // No debería pasar nunca, pero mejor una pantalla de error que un crash
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const Scaffold(
            body: Center(child: Text('Ruta no encontrada')),
          ),
        );
    }
  }
}
