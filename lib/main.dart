import 'package:flutter/material.dart';

import 'app.dart';
import 'data/database_helper.dart';
import 'services/ajustes_controller.dart';
import 'services/preferencias_service.dart';

// Punto de entrada. Es async porque hay que esperar a las preferencias y a la BD
Future<void> main() async {
  // Necesario para usar plugins (shared_preferences, sqflite) antes de runApp.
  WidgetsFlutterBinding.ensureInitialized();

  // Se cargan las preferencias ANTES de runApp: así la app arranca ya con
  // el tema correcto y no hay parpadeo.
  final ajustes = AjustesController(PreferenciasService.instancia);
  await ajustes.cargar();

  // Se abre la base de datos (crea las tablas o aplica la migración).
  try {
    await DatabaseHelper.instancia.database;
  } catch (e) {
    // Si falla no paramos la app, ya saltará el error en cada pantalla
    debugPrint('Error al abrir la base de datos: $e');
  }

  // Le pasamos el controller ya cargado
  runApp(Game2048App(ajustes: ajustes));
}
