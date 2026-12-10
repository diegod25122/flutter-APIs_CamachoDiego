import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'app_exception.dart';

/// Convierte cualquier error en [AppException] y lo registra en consola
/// para que el desarrollador pueda diagnosticarlo (HU-01 escenario 3).
AppException mapToAppException(Object error, StackTrace stackTrace) {
  final exception = _map(error);
  debugPrint(
    '[ERROR] ${exception.type.label} '
    '| código: ${exception.statusCode ?? 'N/A'} '
    '| ${exception.technicalDetail}',
  );
  debugPrintStack(stackTrace: stackTrace, label: '[ERROR] stacktrace', maxFrames: 8);
  return exception;
}

AppException _map(Object error) {
  if (error is AppException) return error;
  if (error is DioException) return _fromDio(error);
  if (error is FormatException || error is TypeError) {
    return AppException(
      type: AppErrorType.invalidResponse,
      message: 'La respuesta del servidor no tiene el formato esperado.',
      technicalDetail: error.toString(),
    );
  }
  return AppException(
    type: AppErrorType.unknown,
    message: 'Ocurrió un error inesperado al cargar los datos.',
    technicalDetail: error.toString(),
  );
}

AppException _fromDio(DioException e) {
  final status = e.response?.statusCode;
  final detail = '${e.type.name}: ${e.message ?? e.error ?? ''} (${e.requestOptions.uri})';

  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return AppException(
        type: AppErrorType.timeout,
        statusCode: status,
        message: 'El servidor tardó demasiado en responder. Intenta nuevamente en unos segundos.',
        technicalDetail: detail,
      );
    case DioExceptionType.connectionError:
    case DioExceptionType.badCertificate:
      return AppException(
        type: AppErrorType.network,
        message: 'No se pudo conectar con el servidor. Revisa tu conexión a internet.',
        technicalDetail: detail,
      );
    case DioExceptionType.badResponse:
      return _fromStatus(status, detail, e.response?.data);
    case DioExceptionType.cancel:
      return AppException(
        type: AppErrorType.unknown,
        message: 'La petición fue cancelada.',
        technicalDetail: detail,
      );
    case DioExceptionType.unknown:
      if (e.error is SocketException) {
        return AppException(
          type: AppErrorType.network,
          message: 'No se pudo conectar con el servidor. Revisa tu conexión a internet.',
          technicalDetail: detail,
        );
      }
      if (e.error is FormatException) {
        return AppException(
          type: AppErrorType.invalidResponse,
          message: 'La respuesta del servidor no tiene el formato esperado.',
          technicalDetail: detail,
        );
      }
      return AppException(
        type: AppErrorType.unknown,
        message: 'Ocurrió un error inesperado al cargar los datos.',
        technicalDetail: detail,
      );
  }
}

AppException _fromStatus(int? status, String detail, Object? body) {
  // football-data.org devuelve {"message": "...", "errorCode": 429}
  final apiMessage = body is Map ? body['message'] : null;
  final fullDetail = apiMessage == null ? detail : '$detail | API: $apiMessage';
  final code = status ?? 0;

  if (code == 429) {
    return AppException(
      type: AppErrorType.rateLimit,
      statusCode: status,
      message: 'Se superó el límite de peticiones del plan gratuito (10 por minuto). '
          'Espera un momento e inténtalo de nuevo.',
      technicalDetail: fullDetail,
    );
  }
  if (code == 400 || code == 401 || code == 403) {
    return AppException(
      type: AppErrorType.unauthorized,
      statusCode: status,
      message: 'La API rechazó la petición. Verifica que la API key sea válida.',
      technicalDetail: fullDetail,
    );
  }
  if (code == 404) {
    return AppException(
      type: AppErrorType.notFound,
      statusCode: status,
      message: 'No se encontró la información solicitada.',
      technicalDetail: fullDetail,
    );
  }
  if (code >= 500) {
    return AppException(
      type: AppErrorType.server,
      statusCode: status,
      message: 'El servicio de datos no está disponible en este momento.',
      technicalDetail: fullDetail,
    );
  }
  return AppException(
    type: AppErrorType.server,
    statusCode: status,
    message: 'El servidor respondió con un error inesperado.',
    technicalDetail: fullDetail,
  );
}