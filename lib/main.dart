import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'src/core/theme/app_theme.dart';
import 'src/core/l10n/app_localizations.dart';
import 'src/config/router.dart';

void main() {
  // Configuration de l'orientation et de la barre d'état
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // Configuration de la barre d'état
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const ColorViewApp());
}

/// Widget racine de l'application ColorView
class ColorViewApp extends StatelessWidget {
  const ColorViewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      // Configuration de base
      title: AppLocalizations.appName,
      debugShowCheckedModeBanner: false,
      
      // Thème de l'application
      theme: AppTheme.theme,
      
      // Configuration du routeur
      routerConfig: AppRouter.router,
      
      // Localisation
      locale: const Locale('fr', 'FR'),
      supportedLocales: const [
        Locale('fr', 'FR'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}