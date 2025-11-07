import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {

  static const String _usernameKey = 'username';

  Future<void> saveUsername(String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usernameKey, username);
  }

  Future<String> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    // Devuelve el nombre guardado, o "Anónimo" si no hay nada
    return prefs.getString(_usernameKey) ?? 'Anónimo';
  }
}