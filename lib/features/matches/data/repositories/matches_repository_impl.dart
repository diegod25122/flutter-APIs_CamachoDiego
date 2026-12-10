import '../../../../core/error/error_mapper.dart';
import '../../domain/entities/match_summary.dart';
import '../../domain/repositories/matches_repository.dart';
import '../datasources/matches_remote_data_source.dart';

class MatchesRepositoryImpl implements MatchesRepository {
  const MatchesRepositoryImpl(this._remote);

  final MatchesRemoteDataSource _remote;

  @override
  Future<List<MatchSummary>> getMatchesBetween({
    required DateTime from,
    required DateTime to,
  }) async {
    try {
      return await _remote.fetchMatches(from: from, to: to);
    } catch (error, stackTrace) {
      // Convierte el error y lo registra en consola (HU-01 escenario 3).
      throw mapToAppException(error, stackTrace);
    }
  }
}
