// Átomo: título da cidade

import 'package:flutter/material.dart';

class CityTitle extends StatelessWidget {
  final String city;
  const CityTitle({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    return Text(
      city,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }
}
