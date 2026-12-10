import 'match_summary.dart';

/// Grupo de partidos de una misma liga (HU-01 escenario 1: "agrupados por liga").
class LeagueMatches {
  const LeagueMatches({
    required this.competitionName,
    required this.areaName,
    required this.matches,
  });

  final String competitionName;
  final String? areaName;
  final List<MatchSummary> matches;
}
