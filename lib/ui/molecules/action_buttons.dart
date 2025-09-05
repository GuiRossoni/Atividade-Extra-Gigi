// Molécula: conjunto de botões de ação

import 'package:flutter/material.dart';
import '../atoms/primary_button.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback onRefresh;
  final VoidCallback onSearchCity;
  const ActionButtons({
    super.key,
    required this.onRefresh,
    required this.onSearchCity,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PrimaryButton(label: 'Atualizar Clima', onPressed: onRefresh),
        const SizedBox(height: 10),
        PrimaryButton(
          label: 'Buscar Nova Cidade',
          outlined: true,
          onPressed: onSearchCity,
        ),
      ],
    );
  }
}
