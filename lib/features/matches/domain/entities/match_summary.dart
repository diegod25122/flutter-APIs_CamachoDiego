/// Partido tal como se muestra en la lista del home.
class MatchSummary {
  const MatchSummary({
    required this.id,
    required this.competitionId,
    required this.competitionName,
    required this.areaName,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeScore,
    required this.awayScore,
    required this.status,
    required this.utcDate,
  });

  final int id;
  final int competitionId;
  final String competitionName;
  final String? areaName;
  final String homeTeam;
  final String awayTeam;
  final int? homeScore;
  final int? awayScore;
  final String status;

  /// Fecha/hora de inicio en UTC (como la entrega la API).
  final DateTime utcDate;

  /// Fecha/hora de inicio en la zona horaria del dispositivo.
  DateTime get localDate => utcDate.toLocal();
}
