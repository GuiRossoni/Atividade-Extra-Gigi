// Átomo: texto da temperatura

import 'package:flutter/material.dart';

class TemperatureText extends StatelessWidget {
  final double temperature;
  const TemperatureText({super.key, required this.temperature});

  @override
  Widget build(BuildContext context) {
    return Text(
      '${temperature.toStringAsFixed(1)}°C',
      style: const TextStyle(
        fontSize: 60,
        fontWeight: FontWeight.w200,
        color: Colors.black87,
      ),
    );
  }
}
