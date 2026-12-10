import '../entities/match_summary.dart';

abstract class MatchesRepository {
  /// Partidos entre [from] y [to] (fechas de calendario, ambos incluidos).
  /// Lanza AppException si la llamada falla.
  Future<List<MatchSummary>> getMatchesBetween({
    required DateTime from,
    required DateTime to,
  });
}
