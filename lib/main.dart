// Refatoração da atividade
// Agora o ponto de entrada fica em lib/main.dart
// e a tela principal está em ui/pages/weather_page.dart

import 'package:flutter/material.dart';
import 'ui/pages/weather_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App do Clima',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      // Mudança: usamos a nova página refatorada
      home: const WeatherPage(),
    );
  }
}
