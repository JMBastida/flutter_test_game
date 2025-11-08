import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  // Clave para guardar en almacenamiento local
  static const String _themeKey = 'themeMode';

  ThemeProvider() {
    loadTheme(); // Cargar el tema guardado en cuanto se inicia la app
  }

  // Carga la preferencia de tema desde SharedPreferences
  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    // 'system' es el valor por defecto si no hay nada guardado
    final themeString = prefs.getString(_themeKey) ?? 'system';
    _themeMode = _getThemeModeFromString(themeString);
    notifyListeners();
  }

  // Guarda la preferencia de tema
  void setTheme(String themeString) async {
    _themeMode = _getThemeModeFromString(themeString);
    notifyListeners(); // Avisa a la UI que debe redibujarse

    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_themeKey, themeString);
  }

  // Helper para convertir el String guardado a un Enum ThemeMode
  ThemeMode _getThemeModeFromString(String themeString) {
    switch (themeString) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }
}