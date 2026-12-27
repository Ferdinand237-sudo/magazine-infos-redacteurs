import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'controllers/redacteur_controller.dart';
import 'views/ajout_redacteur_page.dart';
import 'views/page_accueil.dart';
import 'views/redacteur_info_page.dart';

const _couleurEncre = Color(0xFF182A3A);
const _couleurAccent = Color(0xFFC65D3A);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp();
  } on FirebaseException catch (error, stackTrace) {
    debugPrint('Initialisation Firebase impossible: $error');
    debugPrintStack(stackTrace: stackTrace);
    runApp(ConfigurationFirebaseRequise(message: error.message ?? error.code));
    return;
  }

  runApp(MonApplication(controller: RedacteurController()));
}

class MonApplication extends StatelessWidget {
  const MonApplication({required this.controller, super.key});

  final RedacteurController controller;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine Infos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _couleurAccent,
          primary: _couleurEncre,
          secondary: _couleurAccent,
          surface: const Color(0xFFFFFCF8),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F3ED),
        appBarTheme: const AppBarTheme(
          backgroundColor: _couleurEncre,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 1,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFE9E2D9)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFD8D0C6)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFD8D0C6)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _couleurAccent, width: 1.6),
          ),
        ),
        useMaterial3: true,
      ),
        initialRoute: '/',
        routes: {
          '/': (_) => PageAccueil(controller: controller),
          '/redacteurs/ajout': (_) => AjoutRedacteurPage(controller: controller),
          '/redacteurs': (_) => RedacteurInfoPage(controller: controller),
        },
    );
  }
}

class ConfigurationFirebaseRequise extends StatelessWidget {
  const ConfigurationFirebaseRequise({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Configuration Firebase',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _couleurAccent),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Configuration requise')),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.cloud_off_outlined, size: 48),
                  const SizedBox(height: 16),
                  Text(
                    'Firebase n’est pas encore configuré.',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Ajoutez le fichier android/app/google-services.json de '
                    'votre projet Firebase, puis relancez l’application. '
                    'Consultez le README pour les étapes de configuration.',
                  ),
                  const SizedBox(height: 16),
                  SelectableText(
                    message,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
