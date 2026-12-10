import 'package:flutter/material.dart';

import '../error/app_exception.dart';

/// Mensaje de error comprensible + detalle técnico (tipo de error y
/// código de estado, si existe) — HU-01 escenario 3.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error});

  final AppException error;

  /// Acepta lo que venga en `snapshot.error` del FutureBuilder.
  factory ErrorView.fromObject(Object? error, {Key? key}) {
    final appError = error is AppException
        ? error
        : AppException(
            type: AppErrorType.unknown,
            message: 'Ocurrió un error inesperado al cargar los datos.',
            technicalDetail: error.toString(),
          );
    return ErrorView(key: key, error: appError);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 56, color: colorScheme.error),
            const SizedBox(height: 16),
            Text(
              error.message,
              textAlign: TextAlign.center,
              style: textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Text(
              'Tipo de error: ${error.type.label}',
              textAlign: TextAlign.center,
              style: textTheme.bodySmall,
            ),
            if (error.statusCode != null)
              Text(
                'Código de estado: ${error.statusCode}',
                textAlign: TextAlign.center,
                style: textTheme.bodySmall,
              ),
          ],
        ),
      ),
    );
  }
}
