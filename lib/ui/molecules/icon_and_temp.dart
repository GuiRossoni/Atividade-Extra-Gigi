// Molécula: combinação de ícone + temperatura

import 'package:flutter/material.dart';
import '../atoms/weather_icon.dart';
import '../atoms/temperature_text.dart';

class IconAndTemp extends StatelessWidget {
  final String icon;
  final double temperature;
  const IconAndTemp({super.key, required this.icon, required this.temperature});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        WeatherIcon(icon: icon),
        const SizedBox(width: 10),
        TemperatureText(temperature: temperature),
      ],
    );
  }
}
