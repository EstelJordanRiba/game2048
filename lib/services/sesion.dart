import '../models/usuario.dart';

/// Usuario que ha iniciado sesión en esta ejecución de la app.
class Sesion {
  Sesion._();

  // No se guarda en ningún sitio: al cerrar la app hay que volver a entrar
  static Usuario? usuarioActual;

  static bool get iniciada => usuarioActual != null;

  // Si no hay nadie logueado se juega como "Invitado"
  static String get nombre => usuarioActual?.usuario ?? 'Invitado';

  static void cerrar() => usuarioActual = null;
}
