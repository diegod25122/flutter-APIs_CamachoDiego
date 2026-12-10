import 'package:dio/dio.dart';

import '../models/match_detail_model.dart';

/// GET /v4/matches/{id}
class MatchDetailRemoteDataSource {
  const MatchDetailRemoteDataSource(this._dio);

  final Dio _dio;

  Future<MatchDetailModel> fetchMatchDetail(int matchId) async {
    final response = await _dio.get<dynamic>('/matches/$matchId');

    final data = response.data;
    if (data is! Map<String, dynamic>) {
      throw const FormatException('El detalle del partido no es un objeto JSON');
    }
    // v4 devuelve el partido en la raíz; se acepta también {"match": {...}}.
    final json = data['match'] is Map<String, dynamic>
        ? data['match'] as Map<String, dynamic>
        : data;

    return MatchDetailModel.fromJson(json);
  }
}
