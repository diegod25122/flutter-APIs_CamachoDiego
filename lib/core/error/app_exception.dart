/// Tipos de error que la app muestra al usuario (HU-01 escenario 3).
enum AppErrorType {
  network('Error de red'),
  timeout('Tiempo de espera agotado'),
  rateLimit('Límite de peticiones excedido'),
  unauthorized('Acceso rechazado por la API'),
  notFound('Recurso no encontrado'),
  server('Error del servidor'),
  invalidResponse('Respuesta inválida'),
  unknown('Error desconocido');

  const AppErrorType(this.label);

  final String label;
}

/// Error único que sale de la capa de datos hacia la presentación.
class AppException implements Exception {
  const AppException({
    required this.type,
    required this.message,
    this.statusCode,
    this.technicalDetail = '',
  });

  final AppErrorType type;

  /// Mensaje comprensible para el usuario.
  final String message;

  /// Código HTTP, si existe.
  final int? statusCode;

  /// Detalle para el desarrollador (se registra en consola).
  final String technicalDetail;

  @override
  String toString() =>
      'AppException(${type.name}, código: ${statusCode ?? 'N/A'}, $technicalDetail)';
}
