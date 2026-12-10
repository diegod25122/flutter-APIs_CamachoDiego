import 'package:flutter/material.dart';

/// Indicador de carga circular en el centro de la pantalla
/// (HU-01 escenario 4).
class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
