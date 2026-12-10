/// Error de la capa de datos con un mensaje legible para la interfaz.
class DatosException implements Exception {
  // mensaje que se enseña al usuario
  final String mensaje;
  // error original de sqflite, por si hay que depurar
  final Object? causa;
  const DatosException(this.mensaje, [this.causa]);

  @override
  String toString() => mensaje;
}
