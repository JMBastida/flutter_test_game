import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_juego/l10n/app_localizations.dart';
import 'package:test_juego/services/local_storage_service.dart'; // Importa el servicio
import '../state/locale_provider.dart';
import '../state/theme_provider.dart';

class SettingsScreen extends StatefulWidget { // 1. Convertido a StatefulWidget
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> { // 2. Creado el Estado

  final LocalStorageService _storageService = LocalStorageService();
  // 3. Controlador para el campo de texto
  late TextEditingController _usernameController;

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController();
    _loadUsername(); // Carga el nombre actual al iniciar
  }

  // Carga el nombre guardado y lo pone en el TextField
  void _loadUsername() async {
    final username = await _storageService.getUsername();
    // Si el nombre no es "Anónimo", lo mostramos
    if (username != 'Anónimo') {
      _usernameController.text = username;
    }
  }

  // Guarda el nombre del TextField
  void _saveUsername() async {
    final l10n = AppLocalizations.of(context)!;
    final username = _usernameController.text;

    // Solo guarda si el texto no está vacío
    if (username.isNotEmpty) {
      await _storageService.saveUsername(username);
      // Muestra un mensaje de confirmación
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.usernameSaved), // "¡Nombre guardado!"
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _usernameController.dispose(); // Limpia el controlador
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final themeProvider = Provider.of<ThemeProvider>(context);
    final localeProvider = Provider.of<LocaleProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsScreenTitle),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Sección de Apariencia (sin cambios) ---
            Text(
              l10n.appearanceSectionTitle,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            // ... (Tus RadioListTile de Tema) ...
            RadioListTile<ThemeMode>(
              title: Text(l10n.lightModeOption),
              value: ThemeMode.light,
              groupValue: themeProvider.themeMode,
              onChanged: (value) {
                if (value != null) {
                  themeProvider.setTheme('light');
                }
              },
            ),
            RadioListTile<ThemeMode>(
              title: Text(l10n.darkModeOption),
              value: ThemeMode.dark,
              groupValue: themeProvider.themeMode,
              onChanged: (value) {
                if (value != null) {
                  themeProvider.setTheme('dark');
                }
              },
            ),
            RadioListTile<ThemeMode>(
              title: Text(l10n.systemModeOption),
              value: ThemeMode.system,
              groupValue: themeProvider.themeMode,
              onChanged: (value) {
                if (value != null) {
                  themeProvider.setTheme('system');
                }
              },
            ),

            const Divider(),
            const SizedBox(height: 10),

            // --- 4. NUEVA SECCIÓN: Nombre de Usuario ---
            Text(
              l10n.usernameSectionTitle, // "Nombre de Usuario"
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: _usernameController,
              decoration: InputDecoration(
                hintText: l10n.usernameHint, // "Tu nombre en la clasificación"
                border: OutlineInputBorder(),
                // Añade un botón de guardar dentro del campo
                suffixIcon: IconButton(
                  icon: Icon(Icons.save),
                  onPressed: _saveUsername, // Llama a la función de guardar
                ),
              ),
              onSubmitted: (_) => _saveUsername(), // Guarda también al pulsar "Enter"
            ),
            const Divider(),
            const SizedBox(height: 10),

            // --- 4. NUEVA SECCIÓN: Idioma ---
            Text(
              l10n.languageSectionTitle, // "Idioma"
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            // Opción: Sistema por Defecto
            RadioListTile<Locale?>(
              title: Text(l10n.languageSystem), // "Idioma del Sistema"
              value: null, // 'null' representa al sistema
              groupValue: localeProvider.locale, // El valor actual
              onChanged: (value) {
                localeProvider.setLocale(null); // Llama al provider
              },
            ),

            // Opción: Español
            RadioListTile<Locale?>(
              title: Text(l10n.languageES), // "Español"
              value: const Locale('es'), // El valor es Locale('es')
              groupValue: localeProvider.locale,
              onChanged: (value) {
                localeProvider.setLocale(value);
              },
            ),

            // Opción: Inglés
            RadioListTile<Locale?>(
              title: Text(l10n.languageEN), // "Inglés"
              value: const Locale('en'),
              groupValue: localeProvider.locale,
              onChanged: (value) {
                localeProvider.setLocale(value);
              },
            ),

            // Opción: Chino
            RadioListTile<Locale?>(
              title: Text(l10n.languageZH), // "Chino"
              value: const Locale('zh'),
              groupValue: localeProvider.locale,
              onChanged: (value) {
                localeProvider.setLocale(value);
              },
            ),

            // Opción: Japonés
            RadioListTile<Locale?>(
              title: Text(l10n.languageJA), // "Japonés"
              value: const Locale('ja'),
              groupValue: localeProvider.locale,
              onChanged: (value) {
                localeProvider.setLocale(value);
              },
            ),
          ],
        ),
      ),
    );
  }
}