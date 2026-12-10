import 'package:flutter/material.dart';

/// Mensaje de texto en el centro de la pantalla
/// (HU-01 escenario 2, HU-02 escenario 2).
class MessageView extends StatelessWidget {
  const MessageView(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}
