// Átomo: botão primário padronizado

import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool outlined;
  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final base = ElevatedButton.styleFrom(
      backgroundColor: outlined ? Colors.white : Colors.lightBlue,
      foregroundColor: outlined ? Colors.lightBlue : Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      textStyle: const TextStyle(fontSize: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: outlined
            ? const BorderSide(color: Colors.lightBlue)
            : BorderSide.none,
      ),
    );

    return ElevatedButton(
      onPressed: onPressed,
      style: base,
      child: Text(label),
    );
  }
}
