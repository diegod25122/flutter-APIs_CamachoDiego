/// Información completa de un partido (HU-03 escenario 2).
class MatchDetail {
  const MatchDetail({
    required this.id,
    required this.competitionName,
    required this.areaName,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeScore,
    required this.awayScore,
    required this.status,
    required this.matchday,
    required this.venue,
    required this.utcDate,
  });

  final int id;
  final String competitionName;

  /// País de la liga (área en football-data.org).
  final String? areaName;
  final String homeTeam;
  final String awayTeam;
  final int? homeScore;
  final int? awayScore;
  final String status;

  /// Nulo en competiciones o fases sin jornadas (HU-03 escenario 4).
  final int? matchday;

  /// Nulo si la API no envía el estadio.
  final String? venue;

  final DateTime utcDate;

  DateTime get localDate => utcDate.toLocal();
}
