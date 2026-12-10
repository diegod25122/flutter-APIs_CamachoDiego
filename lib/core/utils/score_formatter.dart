/// Estados de football-data.org en los que el partido todavía no ha comenzado.
const Set<String> _notStartedStatuses = {
  'SCHEDULED',
  'TIMED',
  'POSTPONED',
  'CANCELLED',
};

/// Devuelve el marcador ("2 - 1") o el indicador 'vs' si el partido
/// no ha comenzado (HU-01 escenario 1, HU-03 escenario 2).
String scoreOrVs({
  required String status,
  required int? homeScore,
  required int? awayScore,
}) {
  if (_notStartedStatuses.contains(status) || homeScore == null || awayScore == null) {
    return 'vs';
  }
  return '$homeScore - $awayScore';
}
