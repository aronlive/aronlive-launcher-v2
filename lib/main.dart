
import 'package:flutter/material.dart';
import 'package:android_intent_plus/android_intent.dart';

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

  Future<void> iniciarMinecraft(BuildContext context) async {
    try {
      const intent = AndroidIntent(
        action: 'android.intent.action.MAIN',
        category: 'android.intent.category.LAUNCHER',
        package: 'com.mojang.minecraftpe',
      );

      await intent.launch();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo abrir Minecraft.'),
        ),
      );
    }
  }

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
            FilledButton.icon(
              onPressed: () => iniciarMinecraft(context),
              icon: const Icon(Icons.play_arrow),
              label: const Text('INICIAR MINECRAFT'),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF1556A0),
                padding: const EdgeInsets.symmetric(vertical: 20),
              ),
            ),
            const SizedBox(height: 12),
            menuButton(context, 'Addons', Icons.extension),
            menuButton(context, 'Mundos', Icons.public),
            menuButton(context, 'Versiones', Icons.layers),
            menuButton(context, 'Ajustes', Icons.settings),
            const Spacer(),
            const Text(
              'ARONLIVE • Versión 0.4.0',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }

  Widget menuButton(BuildContext context, String name, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: FilledButton.icon(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Sección $name próximamente')),
          );
        },
        icon: Icon(icon),
        label: Text(name),
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF1556A0),
          padding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}
