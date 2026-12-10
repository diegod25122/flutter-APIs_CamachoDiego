import 'package:flutter_test/flutter_test.dart';
import 'package:futbol_app/core/utils/score_formatter.dart';
import 'package:futbol_app/features/matches/domain/entities/match_summary.dart';
import 'package:futbol_app/features/matches/domain/repositories/matches_repository.dart';
import 'package:futbol_app/features/matches/domain/usecases/get_matches_by_date.dart';

class _FakeMatchesRepository implements MatchesRepository {
  _FakeMatchesRepository(this.matches);

  final List<MatchSummary> matches;
  DateTime? requestedFrom;
  DateTime? requestedTo;

  @override
  Future<List<MatchSummary>> getMatchesBetween({
    required DateTime from,
    required DateTime to,
  }) async {
    requestedFrom = from;
    requestedTo = to;
    return matches;
  }
}

MatchSummary _match(int id, int competitionId, String league, DateTime localStart) {
  return MatchSummary(
    id: id,
    competitionId: competitionId,
    competitionName: league,
    areaName: 'País',
    homeTeam: 'Local $id',
    awayTeam: 'Visitante $id',
    homeScore: null,
    awayScore: null,
    status: 'TIMED',
    utcDate: localStart.toUtc(),
  );
}

void main() {
  group('GetMatchesByDate (HU-01 / HU-02)', () {
    test('solo devuelve partidos cuya hora local cae en la fecha pedida', () async {
      final repo = _FakeMatchesRepository([
        _match(1, 10, 'Premier League', DateTime(2026, 12, 10, 20, 0)),
        _match(2, 10, 'Premier League', DateTime(2026, 12, 9, 23, 30)),
        _match(3, 20, 'Primera Division', DateTime(2026, 12, 11, 0, 30)),
        _match(4, 20, 'Primera Division', DateTime(2026, 12, 10, 9, 0)),
      ]);

      final result = await GetMatchesByDate(repo)(DateTime(2026, 12, 10, 15, 0));

      expect(repo.requestedFrom, DateTime(2026, 12, 9));
      expect(repo.requestedTo, DateTime(2026, 12, 11));
      expect(result.length, 2);
      expect(result.expand((l) => l.matches).map((m) => m.id).toSet(), {1, 4});
    });

    test('agrupa por liga', () async {
      final repo = _FakeMatchesRepository([
        _match(1, 10, 'Premier League', DateTime(2026, 12, 10, 10, 0)),
        _match(2, 10, 'Premier League', DateTime(2026, 12, 10, 12, 0)),
        _match(3, 20, 'Bundesliga', DateTime(2026, 12, 10, 14, 0)),
      ]);

      final result = await GetMatchesByDate(repo)(DateTime(2026, 12, 10));

      expect(result.map((l) => l.competitionName), ['Bundesliga', 'Premier League']);
      expect(result.last.matches.length, 2);
    });

    test('sin partidos en la fecha devuelve lista vacía', () async {
      final repo = _FakeMatchesRepository([
        _match(1, 10, 'Premier League', DateTime(2026, 12, 12, 10, 0)),
      ]);

      final result = await GetMatchesByDate(repo)(DateTime(2026, 12, 10));

      expect(result, isEmpty);
    });
  });

  group('scoreOrVs', () {
    test("muestra 'vs' si no ha comenzado", () {
      expect(scoreOrVs(status: 'TIMED', homeScore: null, awayScore: null), 'vs');
    });

    test('muestra el marcador si ya comenzó', () {
      expect(scoreOrVs(status: 'FINISHED', homeScore: 2, awayScore: 1), '2 - 1');
    });
  });
}
