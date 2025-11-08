import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {

  // 'null' significa "usar el idioma del sistema"
  Locale? _locale;
  Locale? get locale => _locale;

  static const String _localeKey = 'localeCode';

  LocaleProvider() {
    loadLocale(); // Cargar el idioma guardado al iniciar
  }

  // Carga el código de idioma (ej. 'es') guardado
  Future<void> loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final localeCode = prefs.getString(_localeKey);

    if (localeCode == null || localeCode.isEmpty) {
      _locale = null; // Usa el sistema
    } else {
      _locale = Locale(localeCode); // Usa el idioma guardado
    }
    notifyListeners();
  }

  // Guarda el idioma
  void setLocale(Locale? locale) async {
    final prefs = await SharedPreferences.getInstance();

    if (locale == null) {
      // Si es nulo, estamos reseteando al idioma del sistema
      _locale = null;
      await prefs.remove(_localeKey);
    } else {
      // Guardamos el código (ej. 'es', 'en')
      _locale = locale;
      await prefs.setString(_localeKey, locale.languageCode);
    }
    notifyListeners();
  }
}