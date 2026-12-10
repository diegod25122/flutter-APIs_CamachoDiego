import 'package:dio/dio.dart';

import '../../../../core/utils/date_formatter.dart';
import '../models/match_summary_model.dart';

/// GET /v4/matches?dateFrom=yyyy-MM-dd&dateTo=yyyy-MM-dd
class MatchesRemoteDataSource {
  const MatchesRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<MatchSummaryModel>> fetchMatches({
    required DateTime from,
    required DateTime to,
  }) async {
    final response = await _dio.get<dynamic>(
      '/matches',
      queryParameters: <String, String>{
        'dateFrom': DateFormatter.toApiDate(from),
        'dateTo': DateFormatter.toApiDate(to),
      },
    );

    final data = response.data;
    if (data is! Map<String, dynamic> || data['matches'] is! List) {
      throw const FormatException('La respuesta de /matches no contiene la lista "matches"');
    }

    return (data['matches'] as List)
        .map((item) => MatchSummaryModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
