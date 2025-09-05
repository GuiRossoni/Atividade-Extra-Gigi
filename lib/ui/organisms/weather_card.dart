// Organismo: Cartão com informações do clima

import 'package:flutter/material.dart';
import '../atoms/city_title.dart';
import '../atoms/description_text.dart';
import '../molecules/icon_and_temp.dart';

class WeatherCard extends StatelessWidget {
  final String city;
  final double temperature;
  final String description;
  final String icon;

  const WeatherCard({
    super.key,
    required this.city,
    required this.temperature,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CityTitle(city: city),
          const SizedBox(height: 10),
          IconAndTemp(icon: icon, temperature: temperature),
          const SizedBox(height: 10),
          DescriptionText(text: description),
        ],
      ),
    );
  }
}
