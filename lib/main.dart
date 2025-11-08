import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:test_juego/screens/main_screen.dart';
import 'package:test_juego/screens/splash_screen.dart';
import 'firebase_options.dart';

import 'l10n/app_localizations.dart';
import 'state/theme_provider.dart';
import 'screens/home_screen.dart';
import 'state/locale_provider.dart'; // 1. AÑADE LA IMPORTACIÓN DEL NUEVO PROVIDER

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    // 2. CAMBIA 'ChangeNotifierProvider' POR 'MultiProvider'
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => LocaleProvider()), // 3. AÑADE EL LOCALEPROVIDER
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 4. CAMBIA 'Consumer' POR 'Consumer2' Y ESPECIFICA AMBOS PROVIDERS
    return Consumer2<ThemeProvider, LocaleProvider>(
      // 5. EL BUILDER AHORA RECIBE AMBOS: 'themeProvider' y 'localeProvider'
      builder: (context, themeProvider, localeProvider, child) {
        return MaterialApp(
          // TÍTULO TRADUCIDO
          onGenerateTitle: (context) {
            return AppLocalizations.of(context)!.appTitle;
          },

          debugShowCheckedModeBanner: false,

          // --- Conexión del Tema ---
          themeMode: themeProvider.themeMode,
          theme: ThemeData(
            brightness: Brightness.light,
            primarySwatch: Colors.indigo,
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primarySwatch: Colors.indigo,
            useMaterial3: true,
          ),

          // --- 6. CONEXIÓN DEL IDIOMA ---
          locale: localeProvider.locale, // <-- USA EL IDIOMA DEL PROVIDER

          // DELEGADOS Y LOCALES (sin cambios)
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,

          home: const SplashScreen(),
        );
      },
    );
  }
}