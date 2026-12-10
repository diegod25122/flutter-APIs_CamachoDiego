/// Configuración de la API football-data.org (v4).
///
/// La key se puede pasar con --dart-define=FOOTBALL_API_KEY=...
/// Si no se pasa, se usa el valor por defecto de abajo.
class ApiConfig {
  ApiConfig._();

  static const String baseUrl = 'https://api.football-data.org/v4';

  /// Se envía en el header `X-Auth-Token` en cada petición.
  static const String apiKey = String.fromEnvironment(
    'FOOTBALL_API_KEY',
    defaultValue: '33b4ce6e8e6e411db276bca1e63d07c0',
  );

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}