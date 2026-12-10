import '../../../../core/utils/date_formatter.dart';
import '../entities/league_matches.dart';
import '../entities/match_summary.dart';
import '../repositories/matches_repository.dart';

/// Devuelve los partidos cuya hora de inicio, en hora local del
/// dispositivo, cae en [localDate], agrupados por liga.
/// (HU-01 escenario 1, HU-02 escenario 1)
class GetMatchesByDate {
  const GetMatchesByDate(this._repository);

  final MatchesRepository _repository;

  Future<List<LeagueMatches>> call(DateTime localDate) async {
    final day = DateFormatter.dateOnly(localDate);

    // La API filtra por fecha UTC. Un día local puede abarcar dos días UTC
    // (en Ecuador, 19:00-23:59 locales ya son "mañana" en UTC), así que se
    // pide un día antes y uno después y se filtra aquí por fecha local.
    final matches = await _repository.getMatchesBetween(
      from: DateTime(day.year, day.month, day.day - 1),
      to: DateTime(day.year, day.month, day.day + 1),
    );

    final sameLocalDay = matches
        .where((match) => DateFormatter.isSameDay(match.localDate, day))
        .toList()
      ..sort((a, b) => a.utcDate.compareTo(b.utcDate));

    final grouped = <int, List<MatchSummary>>{};
    for (final match in sameLocalDay) {
      grouped.putIfAbsent(match.competitionId, () => <MatchSummary>[]).add(match);
    }

    final leagues = grouped.values
        .map(
          (list) => LeagueMatches(
            competitionName: list.first.competitionName,
            areaName: list.first.areaName,
            matches: List.unmodifiable(list),
          ),
        )
        .toList()
      ..sort((a, b) => a.competitionName.compareTo(b.competitionName));

    return leagues;
  }
}
