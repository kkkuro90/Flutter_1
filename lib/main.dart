import 'package:calculator_lab1/CalculatorScreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator_ProsekovND_IVT31b',
      theme: ThemeData.dark(),
      home: const CalculatorScreen(),
    );
  }
}
