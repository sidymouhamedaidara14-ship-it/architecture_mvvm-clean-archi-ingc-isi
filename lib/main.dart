import 'package:app_mvvm_isi/app_state.dart';
import 'package:app_mvvm_isi/utils/routeur.dart';
import 'package:app_mvvm_isi/utils/theme_perso.dart';
import 'package:app_mvvm_isi/views/page_accueil.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main() {
  AppState appState = AppState();
  runApp(
    ChangeNotifierProvider(
      //create: (context) => AppState(),
      create: (context) => appState,
      child: MonApplication(),
    ),
  );
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    print("Construction de l'application");

    context.watch<AppState>(); //S'abonne "MonApplication" à AppState

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routeur.routeInitiale,
      routes: Routeur.routes,
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (context) => PageAccueil()),

      locale: Locale('fr', 'FR'),
      supportedLocales: [Locale('fr', 'FR'), Locale('en', 'US')],
      localizationsDelegates: [
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      theme: ThemePerso.modeClair,
      darkTheme: ThemePerso.modeSombre,

      //la sélection du theme
      themeMode: AppState().themechoisi ?? ThemeMode.system,
    );
  }
}
