import 'package:flutter/material.dart';

void main() {
  runApp(const VyoraApp());
}

class VyoraApp extends StatelessWidget {
  const VyoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VYORA',
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.dark,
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
      appBar: AppBar(title: const Text('VYORA')),
      body: const Center(
        child: Text(
          'VYORA में आपका स्वागत है!',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
