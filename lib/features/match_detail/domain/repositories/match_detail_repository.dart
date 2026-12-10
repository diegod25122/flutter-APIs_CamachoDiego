import '../entities/match_detail.dart';

abstract class MatchDetailRepository {
  /// Lanza AppException si la llamada falla.
  Future<MatchDetail> getMatchDetail(int matchId);
}
