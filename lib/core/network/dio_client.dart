import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../config/api_config.dart';

/// Crea el único cliente Dio de la app: base URL, timeouts,
/// header de autenticación y registro de peticiones en consola.
Dio buildDioClient() {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      connectTimeout: ApiConfig.connectTimeout,
      receiveTimeout: ApiConfig.receiveTimeout,
      responseType: ResponseType.json,
      headers: <String, String>{'X-Auth-Token': ApiConfig.apiKey},
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        debugPrint('[API] --> ${options.method} ${options.uri}');
        handler.next(options);
      },
      onResponse: (response, handler) {
        debugPrint(
          '[API] <-- ${response.statusCode} ${response.requestOptions.uri}',
        );
        handler.next(response);
      },
      onError: (error, handler) {
        debugPrint(
          '[API] <-- ERROR ${error.type.name} '
          '| código: ${error.response?.statusCode ?? 'N/A'} '
          '| ${error.requestOptions.uri}',
        );
        handler.next(error);
      },
    ),
  );

  return dio;
}
