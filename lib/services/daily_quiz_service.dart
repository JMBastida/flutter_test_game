import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart'; // Necesitamos esto para formatear fechas

class DailyQuizService {

  static const String _storageKey = 'lastDailyPlayDate';
  static const String _iqKey = 'lastIQPlayTimestamp';

  // Devuelve la fecha de hoy como un String 'yyyy-MM-dd'
  String _getTodayDateString() {
    return DateFormat('yyyy-MM-dd').format(DateTime.now());
  }

  /// Comprueba si el usuario puede jugar al test diario.
  /// Devuelve 'true' si NO ha jugado hoy.
  Future<bool> canPlayDailyQuiz() async {
    final prefs = await SharedPreferences.getInstance();
    final lastPlayDate = prefs.getString(_storageKey);

    // Si la fecha guardada es distinta a la de hoy, puede jugar
    return lastPlayDate != _getTodayDateString();
  }

  /// Marca el test diario como jugado hoy.
  Future<void> markDailyQuizAsPlayed() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, _getTodayDateString());
  }

  // (Opcional, para pruebas) Resetea el estado
  Future<void> clearDailyQuiz() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }

  /// Comprueba si han pasado 72 horas (3 días)
  Future<bool> canPlayIQTest() async {
    final prefs = await SharedPreferences.getInstance();
    final lastPlayTimestampStr = prefs.getString(_iqKey);

    // Si nunca ha jugado, puede jugar
    if (lastPlayTimestampStr == null) {
      return true;
    }

    try {
      // Convierte el string guardado de nuevo a DateTime
      final lastPlayTime = DateTime.parse(lastPlayTimestampStr);
      final now = DateTime.now();

      // Calcula la diferencia
      final difference = now.difference(lastPlayTime);

      // 3 días = 72 horas. Devuelve 'true' si la diferencia es >= 72 horas
      return difference.inHours >= 72;

    } catch (e) {
      // Si hay un error al leer la fecha, deja jugar por si acaso
      return true;
    }
  }

  /// Guarda la marca de tiempo exacta de cuándo se jugó
  Future<void> markIQTestAsPlayed() async {
    final prefs = await SharedPreferences.getInstance();
    // Guarda la fecha y hora actual completa como un string
    await prefs.setString(_iqKey, DateTime.now().toIso8601String());
  }

  Future<void> clearIQTest() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_iqKey); // <--- Helper para tus pruebas
  }
}