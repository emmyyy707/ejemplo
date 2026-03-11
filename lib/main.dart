import 'package:flutter/material.dart';

void main() {
  runApp(const AnimalCrossingApp());
}

class AnimalCrossingApp extends StatelessWidget {
  const AnimalCrossingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animal Crossing App',
      initialRoute: '/',
      routes: {
        '/': (context) => const IslaScreen(),
        '/museo': (context) => const MuseoScreen(),
      },
    );
  }
}

class IslaScreen extends StatelessWidget {
  const IslaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🏝️ Isla Animal Crossing'),
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text('Ir al Museo 🦉'),
          onPressed: () {
            Navigator.pushNamed(context, '/museo');
          },
        ),
      ),
    );
  }
}

class MuseoScreen extends StatelessWidget {
  const MuseoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🦉 Museo de Blathers'),
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text('Volver a la Isla'),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}