
import 'package:flutter/material.dart';

void main() {
  runApp(const AronliveApp());
}

class AronliveApp extends StatelessWidget {
  const AronliveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aronlive Launcher',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF071426),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ARONLIVE LAUNCHER',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF102C50),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 25),
            const Icon(
              Icons.sports_esports,
              size: 90,
              color: Colors.blueAccent,
            ),
            const SizedBox(height: 15),
            const Text(
              'Minecraft Bedrock',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            launcherButton(
              context,
              'Iniciar Minecraft',
              Icons.play_arrow,
              () => showMessage(context, 'Próximamente: iniciar Minecraft'),
            ),
            launcherButton(
              context,
              'Addons',
              Icons.extension,
              () => showMessage(context, 'Sección de Addons'),
            ),
            launcherButton(
              context,
              'Mundos',
              Icons.public,
              () => showMessage(context, 'Sección de Mundos'),
            ),
            launcherButton(
              context,
              'Versiones',
              Icons.layers,
              () => showMessage(context, 'Sección de Versiones'),
            ),
            launcherButton(
              context,
              'Ajustes',
              Icons.settings,
              () => showMessage(context, 'Sección de Ajustes'),
            ),
            const Spacer(),
            const Text(
              'ARONLIVE • Versión 0.3.0',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }

  Widget launcherButton(
    BuildContext context,
    String text,
    IconData icon,
    VoidCallback action,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: FilledButton.icon(
        onPressed: action,
        icon: Icon(icon),
        label: Text(text),
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF1556A0),
          padding: const EdgeInsets.symmetric(vertical: 17),
        ),
      ),
    );
  }
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}
