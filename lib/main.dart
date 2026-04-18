import 'package:flutter/material.dart';
import 'animaciones/implicit_screen/implicit_animation_example.dart';
import 'animaciones/explicit_screen/explicit_animation_sample.dart';

void main() {
  runApp(const AnimacionesApp());
}

class AnimacionesApp extends StatelessWidget {
  const AnimacionesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animaciones en Flutter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animaciones'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ImplicitAnimationExample(),
                  ),
                );
              },
              child: const Text('Animación Implícita'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ExplicitAnimationSample(),
                  ),
                );
              },
              child: const Text('Animación Explícita'),
            ),
          ],
        ),
      ),
    );
  }
}