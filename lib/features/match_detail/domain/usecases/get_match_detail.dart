import '../entities/match_detail.dart';
import '../repositories/match_detail_repository.dart';

/// Consulta la API con el id del partido seleccionado (HU-03 escenario 1).
class GetMatchDetail {
  const GetMatchDetail(this._repository);

  final MatchDetailRepository _repository;

  Future<MatchDetail> call(int matchId) => _repository.getMatchDetail(matchId);
}
