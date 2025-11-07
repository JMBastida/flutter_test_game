import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_juego/l10n/app_localizations.dart';
import 'package:test_juego/services/local_storage_service.dart';
import 'package:test_juego/state/locale_provider.dart';
import 'package:test_juego/state/theme_provider.dart';

// 1. Ya no es un StatefulWidget que maneja un Scaffold,
//    sino un StatefulWidget que maneja el contenido de la página.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final LocalStorageService _storageService = LocalStorageService();
  late TextEditingController _usernameController;

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController();
    _loadUsername();
  }

  void _loadUsername() async {
    final username = await _storageService.getUsername();
    if (username != 'Anónimo' && mounted) {
      _usernameController.text = username;
    }
  }

  void _saveUsername() async {
    final l10n = AppLocalizations.of(context)!;
    final username = _usernameController.text;

    if (username.isNotEmpty) {
      await _storageService.saveUsername(username);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.usernameSaved),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  // 2. ELIMINAMOS EL WIDGET 'Scaffold' y 'AppBar'
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final themeProvider = Provider.of<ThemeProvider>(context);
    final localeProvider = Provider.of<LocaleProvider>(context);

    // 3. Usamos SafeArea para que el contenido respete los bordes de la pantalla
    return SafeArea(
      // Usamos 'bottom: false' para que el padding inferior no sea tan grande,
      // ya que nuestra barra de navegación ya tiene su propio padding.
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // --- Sección de Apariencia ---
          _buildSectionTitle(context, l10n.appearanceSectionTitle),
          RadioListTile<ThemeMode>(
            title: Text(l10n.lightModeOption, style: const TextStyle(color: Colors.white)),
            activeColor: Colors.white,
            value: ThemeMode.light,
            groupValue: themeProvider.themeMode,
            onChanged: (value) => themeProvider.setTheme('light'),
          ),
          RadioListTile<ThemeMode>(
            title: Text(l10n.darkModeOption, style: const TextStyle(color: Colors.white)),
            activeColor: Colors.white,
            value: ThemeMode.dark,
            groupValue: themeProvider.themeMode,
            onChanged: (value) => themeProvider.setTheme('dark'),
          ),
          RadioListTile<ThemeMode>(
            title: Text(l10n.systemModeOption, style: const TextStyle(color: Colors.white)),
            activeColor: Colors.white,
            value: ThemeMode.system,
            groupValue: themeProvider.themeMode,
            onChanged: (value) => themeProvider.setTheme('system'),
          ),

          const Divider(color: Colors.white30),
          const SizedBox(height: 10),

          // --- Sección de Nombre de Usuario ---
          _buildSectionTitle(context, l10n.usernameSectionTitle),
          const SizedBox(height: 10),
          TextField(
            controller: _usernameController,
            style: const TextStyle(color: Colors.white), // Texto de entrada blanco
            decoration: InputDecoration(
              hintText: l10n.usernameHint,
              hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
              // Bordes
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white.withOpacity(0.5)),
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white),
              ),
              // Icono de guardar
              suffixIcon: IconButton(
                icon: const Icon(Icons.save, color: Colors.white),
                onPressed: _saveUsername,
              ),
            ),
            onSubmitted: (_) => _saveUsername(),
          ),

          const Divider(color: Colors.white30),
          const SizedBox(height: 10),

          // --- Sección de Idioma ---
          _buildSectionTitle(context, l10n.languageSectionTitle),
          RadioListTile<Locale?>(
            title: Text(l10n.languageSystem, style: const TextStyle(color: Colors.white)),
            activeColor: Colors.white,
            value: null,
            groupValue: localeProvider.locale,
            onChanged: (value) => localeProvider.setLocale(null),
          ),
          RadioListTile<Locale?>(
            title: Text(l10n.languageES, style: const TextStyle(color: Colors.white)),
            activeColor: Colors.white,
            value: const Locale('es'),
            groupValue: localeProvider.locale,
            onChanged: (value) => localeProvider.setLocale(value),
          ),
          RadioListTile<Locale?>(
            title: Text(l10n.languageEN, style: const TextStyle(color: Colors.white)),
            activeColor: Colors.white,
            value: const Locale('en'),
            groupValue: localeProvider.locale,
            onChanged: (value) => localeProvider.setLocale(value),
          ),
          RadioListTile<Locale?>(
            title: Text(l10n.languageZH, style: const TextStyle(color: Colors.white)),
            activeColor: Colors.white,
            value: const Locale('zh'),
            groupValue: localeProvider.locale,
            onChanged: (value) => localeProvider.setLocale(value),
          ),
          RadioListTile<Locale?>(
            title: Text(l10n.languageJA, style: const TextStyle(color: Colors.white)),
            activeColor: Colors.white,
            value: const Locale('ja'),
            groupValue: localeProvider.locale,
            onChanged: (value) => localeProvider.setLocale(value),
          ),

          // 4. Añadimos un espacio al final para que no lo tape la barra de vidrio
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  // 5. Helper para los títulos de sección (para que se vean bien sobre el fondo)
  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.bold,
        color: Colors.white, // Título en blanco
      ),
    );
  }
}