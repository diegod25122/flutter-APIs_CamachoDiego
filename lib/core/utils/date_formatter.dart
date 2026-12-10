/// Utilidades de fecha. Todas reciben fechas YA en hora local,
/// excepto [toApiDate], que solo arma el texto yyyy-MM-dd.
class DateFormatter {
  DateFormatter._();

  static const List<String> _weekdays = [
    'lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado', 'domingo',
  ];
  static const List<String> _months = [
    'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio', 'julio',
    'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre',
  ];

  static String _two(int value) => value.toString().padLeft(2, '0');

  /// Fecha sin hora (medianoche local).
  static DateTime dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Formato que espera football-data.org en dateFrom / dateTo.
  static String toApiDate(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-${_two(date.month)}-${_two(date.day)}';

  /// 10/12/2026
  static String shortDate(DateTime date) =>
      '${_two(date.day)}/${_two(date.month)}/${date.year}';

  /// Jueves 10 de diciembre de 2026
  static String longDate(DateTime date) {
    final weekday = _weekdays[date.weekday - 1];
    final capitalized = weekday[0].toUpperCase() + weekday.substring(1);
    return '$capitalized ${date.day} de ${_months[date.month - 1]} de ${date.year}';
  }

  /// 20:00
  static String time(DateTime date) => '${_two(date.hour)}:${_two(date.minute)}';
}
