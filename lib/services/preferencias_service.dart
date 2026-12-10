import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';

/// Servicio que encapsula SharedPreferences (almacenamiento clave-valor).
/// Las claves son constantes: no hay cadenas repetidas por el código.
class PreferenciasService {
  static const String claveModoTema = 'modo_tema';
  static const String clavePaletaFichas = 'paleta_fichas';
  static const String claveUltimoJugador = 'ultimo_jugador';
  static const String claveMejorPuntuacion = 'mejor_puntuacion';
  static const String claveVibracion = 'vibracion';

  // Singleton, igual que el DatabaseHelper
  PreferenciasService._();
  static final PreferenciasService instancia = PreferenciasService._();

  SharedPreferences? _prefs;

  // getInstance solo se llama una vez, después se reutiliza
  Future<SharedPreferences> get _p async =>
      _prefs ??= await SharedPreferences.getInstance();

  // --------------------------------------------------------- Modo de tema

  // Se guarda el nombre del enum ("light", "dark" o "system")
  Future<void> guardarModoTema(ThemeMode modo) async {
    final p = await _p;
    await p.setString(claveModoTema, modo.name);
  }

  /// Si no hay valor guardado, el modo por defecto es ThemeMode.system.
  Future<ThemeMode> leerModoTema() async {
    final p = await _p;
    final valor = p.getString(claveModoTema);
    return ThemeMode.values.firstWhere(
      (m) => m.name == valor,
      orElse: () => ThemeMode.system,
    );
  }

  // ----------------------------------------------------- Colores fichas

  Future<void> guardarPaletaFichas(PaletaFichas paleta) async {
    final p = await _p;
    await p.setString(clavePaletaFichas, paleta.name);
  }

  // Si no hay nada guardado (o es un valor raro) se usa la clásica
  Future<PaletaFichas> leerPaletaFichas() async {
    final p = await _p;
    final valor = p.getString(clavePaletaFichas);
    return PaletaFichas.values.firstWhere(
      (e) => e.name == valor,
      orElse: () => PaletaFichas.clasica,
    );
  }

  // ------------------------------------------- Ampliaciones opcionales

  // Para rellenar el campo de usuario en el login
  Future<void> guardarUltimoJugador(String nombre) async {
    final p = await _p;
    await p.setString(claveUltimoJugador, nombre);
  }

  Future<String?> leerUltimoJugador() async {
    final p = await _p;
    return p.getString(claveUltimoJugador);
  }

  /// Solo se sobrescribe si la nueva puntuación es mayor.
  Future<void> guardarMejorPuntuacion(int puntuacion) async {
    final p = await _p;
    final actual = p.getInt(claveMejorPuntuacion) ?? 0;
    if (puntuacion > actual) {
      await p.setInt(claveMejorPuntuacion, puntuacion);
    }
  }

  Future<int> leerMejorPuntuacion() async {
    final p = await _p;
    return p.getInt(claveMejorPuntuacion) ?? 0;
  }

  // Botón de ajustes para poner el récord a 0
  Future<void> reiniciarMejorPuntuacion() async {
    final p = await _p;
    await p.remove(claveMejorPuntuacion);
  }

  Future<void> guardarVibracion(bool activa) async {
    final p = await _p;
    await p.setBool(claveVibracion, activa);
  }

  // Por defecto la vibración está activada
  Future<bool> leerVibracion() async {
    final p = await _p;
    return p.getBool(claveVibracion) ?? true;
  }
}
