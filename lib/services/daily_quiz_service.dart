import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart'; // Necesitamos esto para formatear fechas

class DailyQuizService {

  static const String _storageKey = 'lastDailyPlayDate';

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
}