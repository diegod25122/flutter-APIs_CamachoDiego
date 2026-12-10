import '../../../../core/error/error_mapper.dart';
import '../../domain/entities/match_detail.dart';
import '../../domain/repositories/match_detail_repository.dart';
import '../datasources/match_detail_remote_data_source.dart';

class MatchDetailRepositoryImpl implements MatchDetailRepository {
  const MatchDetailRepositoryImpl(this._remote);

  final MatchDetailRemoteDataSource _remote;

  @override
  Future<MatchDetail> getMatchDetail(int matchId) async {
    try {
      return await _remote.fetchMatchDetail(matchId);
    } catch (error, stackTrace) {
      throw mapToAppException(error, stackTrace);
    }
  }
}
