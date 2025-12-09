import 'package:flutter/material.dart';
import 'package:cafeteria_jacm/destinos.dart';
import 'package:cafeteria_jacm/lib/menu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Turismo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Destinos(),
    );
  }
}