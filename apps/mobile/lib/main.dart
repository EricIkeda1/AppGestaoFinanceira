import 'package:flutter/material.dart';

void main() {
  runApp(const Cr3s1aApp());
}

class Cr3s1aApp extends StatelessWidget {
  const Cr3s1aApp({super.key});

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF7044DB);

    return MaterialApp(
      title: 'CR3S1A',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F6FB),
      ),
      home: const Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_graph_rounded, size: 64, color: purple),
                SizedBox(height: 16),
                Text(
                  'CR3S1A',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 8),
                Text(
                  'Gestão financeira inteligente',
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                Text('Seu dinheiro, com mais clareza e controle.'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}